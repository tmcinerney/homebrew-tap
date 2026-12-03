cask "soundscope" do
  version "0.3.1"
  sha256 "8b168280a3d4de111ee2acba6afbfa6ec918923fadc71aa6946bcb0c9d7731a0"

  url "https://github.com/tmcinerney/SoundScope/releases/download/v#{version}/SoundScope-#{version}-macOS.dmg"
  name "SoundScope"
  desc "Floating audio visualizer bar and zero-latency AUv2 DAW send plugin"
  homepage "https://github.com/tmcinerney/SoundScope"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SoundScope.app"
  audio_unit_plugin "SoundScopeSend.component"

  caveats <<~EOS
    Restart Ableton Live / MPC Desktop after install to load SoundScope Send (AUv2).
  EOS
end
