#!/usr/bin/env bash
# Write Formula/devdeck.rb for a devdeck release, using the prebuilt (signed, notarized on
# macOS) binaries attached to it and their published .sha256 files.
#   scripts/devdeck-formula.sh 0.1.0
set -euo pipefail
version="${1:?usage: $0 VERSION}"
base="https://github.com/tmcinerney/devdeck/releases/download/v${version}"
sha() {
  local s
  s=$(curl --fail --location --silent --show-error "${base}/devdeck-v${version}-$1.tar.gz.sha256" | awk '{print $1}')
  [[ "$s" =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for $1" >&2; exit 1; }
  printf %s "$s"
}
arm_mac=$(sha aarch64-apple-darwin)
intel_mac=$(sha x86_64-apple-darwin)
arm_linux=$(sha aarch64-unknown-linux-gnu)
intel_linux=$(sha x86_64-unknown-linux-gnu)
cat > "$(dirname "$0")/../Formula/devdeck.rb" <<RUBY
class Devdeck < Formula
  desc "Terminal dashboard and CLI for every running devenv stack"
  homepage "https://github.com/tmcinerney/devdeck"
  version "${version}"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release binaries; the macOS ones are signed and notarized.
  on_macos do
    on_arm do
      url "${base}/devdeck-v${version}-aarch64-apple-darwin.tar.gz"
      sha256 "${arm_mac}"
    end
    on_intel do
      url "${base}/devdeck-v${version}-x86_64-apple-darwin.tar.gz"
      sha256 "${intel_mac}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/devdeck-v${version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "${arm_linux}"
    end
    on_intel do
      url "${base}/devdeck-v${version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "${intel_linux}"
    end
  end

  def install
    bin.install "devdeck"
    generate_completions_from_executable(bin/"devdeck", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devdeck --version")
    assert_match "devdeck", shell_output("#{bin}/devdeck skill")
  end
end
RUBY
