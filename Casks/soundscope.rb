cask "soundscope" do
  version "0.3.0"
  sha256 "bfc92d0f859863ada164706040125afd1c638273213b3307474439f1a73bd700"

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
