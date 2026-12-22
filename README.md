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
| [`chromie`](https://github.com/tmcinerney/Chromie) | World of Warcraft companion overlay with context-aware answers |
| [`soundscope`](https://github.com/tmcinerney/SoundScope) | Native macOS floating audio visualizer bar + zero-latency AUv2 DAW send plugin (signed & notarized) |
| [`voiceink-personal`](https://github.com/tmcinerney/VoiceInk) | Unofficial personal build of VoiceInk (signed & notarized) |
| `kensington-konnect` | Kensington Konnect utility |

## Automatic updates

Scheduled workflows for devdeck, Beckon, Chromie, SoundScope and VoiceInk check each
project's latest public release daily and open a pull request with the new checksum.
They can also be run manually from the Actions page. Changes stay reviewable; merging the pull request publishes the update to this tap.
