cask "chromie" do
  version "0.1.29"
  sha256 "0ddb91f5ff815876b3a4de2e477f6cac84fd8709f9dd6714f1fcb32dd180173a"

  url "https://github.com/tmcinerney/Chromie/releases/download/v#{version}/Chromie-#{version}-macOS.dmg"
  name "Chromie"
  desc "World of Warcraft companion overlay with context-aware answers"
  homepage "https://github.com/tmcinerney/Chromie"

  depends_on macos: :sonoma

  app "Chromie.app"

  zap trash: [
    "~/Library/Application Support/Chromie",
    "~/Library/Preferences/sh.trav.chromie.plist",
    "~/Library/Saved Application State/sh.trav.chromie.savedState",
  ]
end
