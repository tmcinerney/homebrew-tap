cask "soundscope" do
  version "0.2.2"
  sha256 "bbaf561f44186220431b034b895bdb1ade08b755b742c452cdd4c84150a89f25"

  url "https://github.com/tmcinerney/SoundScope/releases/download/v#{version}/SoundScope-#{version}-macOS.dmg"
  name "SoundScope"
  desc "Floating audio visualizer bar and zero-latency AUv2 DAW send plugin"
  homepage "https://github.com/tmcinerney/SoundScope"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SoundScope.app"
  audio_unit_plugin "SoundScopeSend.component"

  caveats <<~EOS
    Restart Ableton Live / MPC Desktop after install to load SoundScope Send (AUv2).
  EOS
end
