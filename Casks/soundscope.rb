cask "soundscope" do
  version "0.4.0"
  sha256 "50d750d87a140acfbbdf264bcd1e0308d9eb7ca4a4dad48f33eafa3209c2aac1"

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
