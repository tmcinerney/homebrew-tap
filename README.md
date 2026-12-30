# tmcinerney/homebrew-tap

Homebrew tap for my open-source tools.

## Usage

```sh
brew tap tmcinerney/tap
brew install <formula>
```

Or in one line:

```sh
brew install tmcinerney/tap/<formula>
```

## Formulae

| Formula | Description |
|---|---|
| [`devdeck`](https://github.com/tmcinerney/devdeck) | Terminal dashboard and CLI for every running devenv stack (Rust) |

## Casks

| Cask | Description |
|---|---|
| [`beckon`](https://github.com/tmcinerney/beckon) | Agent status and focus keys for the Creator Micro, Glove80 and other pads (signed & notarized) |
| [`soundscope`](https://github.com/tmcinerney/SoundScope) | Native macOS floating audio visualizer bar + zero-latency AUv2 DAW send plugin (signed & notarized) |
| [`voiceink-personal`](https://github.com/tmcinerney/VoiceInk) | Unofficial personal build of VoiceInk (signed & notarized) |
| `kensington-konnect` | Kensington Konnect utility |

## Release updates

**Update devdeck formula** checks for a new release daily. **Check Beckon cask
update** starts checking releases after the cask moves to Swift. It verifies the
published ZIP and shows the proposed cask diff in the job log for review.

### Beckon Swift cask

The first Swift release changes the executable path. The updater leaves the
Rust cask alone until that change has been reviewed. To check a proposed cask
against the matching release, run
`scripts/beckon-cask.sh --check "$version" "$archive"`.

Set `version` and `archive` to the newer release version and its final notarized
ZIP. The verification needs Apple Silicon, macOS 14 or later, and Xcode
command-line tools.

```sh
candidate="$(mktemp -d)/beckon.rb"
scripts/beckon-cask.sh "$version" "$archive" > "$candidate" &&
  diff -u Casks/beckon.rb "$candidate"
```

Compare the SHA-256 with the released asset and test the upgrade before
replacing `Casks/beckon.rb` with the reviewed result. The same cask token
installs `Beckon.app` and changes the linked command from `beckon` to
`beckonctl`. The new app requires Apple Silicon and macOS 13 or later.

The Swift app has its own bundle identifier. Review its local permissions on
first launch. Check existing assignments in the app while keeping the Rust
configuration available. A Homebrew upgrade runs the previous cask's uninstall
instructions, which remove the Rust launch agent if Homebrew finds it. Keep its
configuration and service setup available for rollback.

To roll back, uninstall the Swift cask without `--zap` and reinstall the old
cask and ZIP from the matching tap and Beckon revisions. Restore the Rust
service with the same setup used before the upgrade.
