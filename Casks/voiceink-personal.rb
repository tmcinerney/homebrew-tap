cask "voiceink-personal" do
  version "2.30"
  sha256 "3bfc0313a939923e8650b16077726dd3ca1d4f6564a03195b088102f50d71c87"

  url "https://github.com/tmcinerney/VoiceInk/releases/download/personal-v#{version}/VoiceInk-#{version}-arm64.zip"
  name "VoiceInk (unofficial personal build)"
  desc "Unofficial build of VoiceInk by Pax and contributors"
  homepage "https://github.com/tmcinerney/VoiceInk"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "VoiceInk.app"
end
