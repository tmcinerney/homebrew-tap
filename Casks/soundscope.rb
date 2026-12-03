cask "soundscope" do
  version "0.2.0"
  sha256 "0e6b325ab3589fe5ee9759bd2ec3598aa0c2cce1cece75b49c610b7122583d69"

  url "https://github.com/tmcinerney/SoundScope/releases/download/v#{version}/SoundScope-#{version}-macOS.dmg"
  name "SoundScope"
  desc "Floating audio visualizer bar and zero-latency AUv2 DAW send plugin"
  homepage "https://github.com/tmcinerney/SoundScope"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SoundScope.app"
  audio_unit_plugin "SoundScopeSend.component"

  caveats <<~EOS
    If macOS Gatekeeper blocks first launch on ad-hoc signed builds, run:
      xattr -dr com.apple.quarantine /Applications/SoundScope.app ~/Library/Audio/Plug-Ins/Components/SoundScopeSend.component

    Restart Ableton Live / MPC Desktop after install to load SoundScope Send (AUv2).
  EOS
end
