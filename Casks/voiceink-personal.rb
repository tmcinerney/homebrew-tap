cask "voiceink-personal" do
  version "2.27.5"
  sha256 "89ba6c8927e001545d865a20f04f5b5330c046604d5984eacaf49f9576bfb283"

  url "https://github.com/tmcinerney/VoiceInk/releases/download/personal-v#{version}/VoiceInk-#{version}-arm64.zip"
  name "VoiceInk (unofficial personal build)"
  desc "Unofficial build of VoiceInk by Pax and contributors"
  homepage "https://github.com/tmcinerney/VoiceInk"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "VoiceInk.app"
end
