#!/bin/bash
# Verify a production Swift ZIP and print its cask for review.
set -euo pipefail

fail() {
  printf '%s\n' "$*" >&2
  exit 1
}

mode=update
if [[ ${1:-} == --check ]]; then mode=check; shift; fi
[[ $# == 2 ]] || fail "Usage: $0 [--check] VERSION /path/to/Beckon-VERSION.zip"
version=$1
archive=$2
version_pattern='(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)'
[[ "$version" =~ ^$version_pattern$ ]] || fail "Use a stable numeric version."
[[ "${archive##*/}" == "Beckon-$version.zip" && -f "$archive" ]] ||
  fail "Provide the production Beckon-$version.zip archive."

tap="$(cd "$(dirname "$0")/.." && pwd -P)"
cask="$tap/Casks/beckon.rb"
grep -Fxq '  binary "#{appdir}/Beckon.app/Contents/Helpers/beckonctl"' "$cask" ||
  fail "Review the Swift app and helper paths before updating the Rust cask."
current="$(/usr/bin/ruby -EUTF-8 -ne 'puts $1 if /^  version "([^"]+)"$/.match($_)' "$cask")"
[[ "$current" =~ ^$version_pattern$ ]] || fail "Could not read the current cask version."
/usr/bin/ruby -e '
  mode = ARGV.shift
  candidate, current = ARGV.map { |version| version.split(".").map(&:to_i) }
  exit((candidate <=> current) == (mode == "check" ? 0 : 1) && (candidate <=> [0, 12, 0]) >= 0 ? 0 : 1)
' "$mode" "$version" "$current" || fail "Check the current Swift version or provide a newer release."

work="$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/beckon-cask.XXXXXX")"
trap '/bin/rm -rf -- "$work"' EXIT
zip="$work/Beckon-$version.zip"
/bin/cp -- "$archive" "$zip"
/usr/bin/unzip -Z1 "$zip" | LC_ALL=C /usr/bin/awk '
  !/^(Beckon[.]app(\/|$)|__MACOSX\/(Beckon[.]app(\/|$)|[.]_Beckon[.]app$|$))/ ||
  /(^|\/)[.][.]?(\/|$)|[[:cntrl:]\\]/ { invalid = 1 }
  END { exit (invalid || NR == 0) }
' || fail "Unexpected paths in the Beckon ZIP."
/usr/bin/unzip -Zl "$zip" | LC_ALL=C /usr/bin/awk '
  /^l/ { symlink = 1 }
  END { exit symlink }
' || fail "Unexpected symbolic links in the Beckon ZIP."
/usr/bin/ditto -x -k "$zip" "$work/app"
app="$work/app/Beckon.app"
plist="$app/Contents/Info.plist"
app_id=sh.trav.beckon.pad-preview
team_id=KMWQ959CHU
helper="$app/Contents/Helpers/beckonctl"
app_binary="$app/Contents/MacOS/BeckonPreview"

[[ "$(/usr/bin/plutil -extract CFBundleShortVersionString raw "$plist")" == "$version" &&
   "$(/usr/bin/plutil -extract CFBundleIdentifier raw "$plist")" == "$app_id" &&
   "$(/usr/bin/plutil -extract CFBundleExecutable raw "$plist")" == BeckonPreview &&
   "$(/usr/bin/plutil -extract LSMinimumSystemVersion raw "$plist")" == 13.0 ]] ||
  fail "Unexpected Swift Beckon bundle metadata."
[[ -x "$app_binary" && -x "$helper" &&
   -s "$app/Contents/Resources/skills/beckon-swift/SKILL.md" &&
   -s "$app/Contents/Resources/skills/beckon-swift/agents/openai.yaml" ]] ||
  fail "The Beckon ZIP is missing its app, command-line helper or skill."

for binary in "$app_binary" "$helper"; do
  [[ "$(/usr/bin/xcrun lipo -archs "$binary")" == arm64 &&
     "$(/usr/bin/xcrun vtool -show-build "$binary" | /usr/bin/awk '$1 == "minos" { print $2 }')" == 13.0 ]] ||
    fail "Expected an arm64 macOS 13.0 binary at ${binary##*/}."
done

# Pin the Developer ID team that signed the published Rust release.
requirement="anchor apple generic and certificate 1[field.1.2.840.113635.100.6.2.6] exists and certificate leaf[field.1.2.840.113635.100.6.1.13] exists and certificate leaf[subject.OU] = \"$team_id\""
/usr/bin/codesign --verify --deep --strict -R "=identifier \"$app_id\" and $requirement" "$app" >&2
/usr/bin/codesign --verify --strict -R "=identifier \"$app_id.beckonctl\" and $requirement" "$helper" >&2
for item in "$app" "$helper"; do
  signature="$(/usr/bin/codesign --display --verbose=2 "$item" 2>&1)"
  [[ "$signature" == *'(runtime)'* && "$signature" == *$'\nTimestamp='* ]] ||
    fail "Expected hardened runtime and a secure timestamp for ${item##*/}."
done
/usr/bin/xcrun stapler validate "$app" >&2
/usr/bin/syspolicy_check distribution "$app" >&2

digest="$(/usr/bin/shasum -a 256 "$zip")"
sha="${digest%% *}"
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || fail "Could not compute the release SHA-256."
if [[ "$mode" == check ]]; then
  grep -Fxq "  sha256 \"$sha\"" "$cask" || fail "The cask checksum does not match the signed ZIP."
  echo "Beckon $version matches the cask."
  exit 0
fi

# Change only release metadata so future updates preserve reviewed cask changes.
grep -Eq '^  sha256 "[0-9a-f]{64}"$' "$cask" || fail "Expected a pinned SHA-256."
/usr/bin/sed -E -e "s/^  version \"[^\"]+\"$/  version \"$version\"/" \
                -e "s/^  sha256 \"[0-9a-f]{64}\"$/  sha256 \"$sha\"/" "$cask"
