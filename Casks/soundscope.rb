cask "soundscope" do
  version "0.3.2"
  sha256 "34e1a1c4745dfe0cbff0cd48af45414e7cfba4a2c38e95f702db120c91291fb5"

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
