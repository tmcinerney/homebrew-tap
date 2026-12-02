cask "voiceink-personal" do
  version "2.27.3"
  sha256 "bb264c2fd5f61c5982da6c71489b01ac6ea71cee8005dae60858f9c74f90c343"

  url "https://github.com/tmcinerney/VoiceInk/releases/download/personal-v#{version}/VoiceInk-#{version}-arm64.zip"
  name "VoiceInk (unofficial personal build)"
  desc "Unofficial build of VoiceInk by Pax and contributors"
  homepage "https://github.com/tmcinerney/VoiceInk"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "VoiceInk.app"
end
