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
| [`beckon`](https://beckon.trav.sh/) | Bind Creator Micro 2 keys to Mac shortcuts and agent sessions |
| [`soundscope`](https://github.com/tmcinerney/SoundScope) | Native macOS floating audio visualizer bar + zero-latency AUv2 DAW send plugin (signed & notarized) |
| [`voiceink-personal`](https://github.com/tmcinerney/VoiceInk) | Unofficial personal build of VoiceInk (signed & notarized) |
| `kensington-konnect` | Kensington Konnect utility |

### Install Beckon

Beckon requires Apple Silicon and macOS 13 or later. For a new installation, run

```sh
brew install --cask tmcinerney/tap/beckon
```

**Upgrading from Rust or a Swift preview?** Follow the
[migration guide](https://github.com/tmcinerney/beckon/blob/main/MIGRATING.md)
first. Back up your settings privately and stop the old controller. The Swift
app supports the Creator Micro 2. Recreate any Rust bindings you need on
the Micro. Glove80 and MacBook hotkeys are no longer supported.

If Homebrew installed the old cask, run
`brew upgrade --cask tmcinerney/tap/beckon`. The previous cask can remove
its launch agent during the upgrade. Keep its configuration and service
setup available for rollback. Avoid `--zap`, which can delete your settings.

Open Beckon, review macOS permissions and check your pad assignments.
The cask links `beckonctl` in place of the old `beckon` command. To let
agents bind keys, turn on **Device → Allow command-line access**.

To roll back, uninstall the Swift cask without `--zap` and reinstall the old
cask and ZIP from the matching tap and Beckon revisions. Restore the Rust
service with the same setup used before the upgrade.

## Release updates

**Update devdeck formula** checks for a new release daily. **Check Beckon cask
update** checks daily for a newer stable release. It verifies the published ZIP
and shows the proposed cask diff in the job log for review.

### Verify a Beckon release

Verification requires Apple Silicon, macOS 14 or later and Xcode command-line
tools. Set `version` to the release number without the leading `v` and
`archive` to the path of the notarized ZIP.

To check the current cask against the matching release, run

```sh
scripts/beckon-cask.sh --check "$version" "$archive"
```

To preview an update to a newer release, run

```sh
candidate="$(mktemp -d)/beckon.rb"
scripts/beckon-cask.sh "$version" "$archive" > "$candidate" &&
  diff -u Casks/beckon.rb "$candidate"
```

Compare the SHA-256 with the released asset and test the upgrade before
replacing `Casks/beckon.rb` with the reviewed result.
