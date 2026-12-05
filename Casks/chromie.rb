cask "chromie" do
  version "0.1.3"
  sha256 "8d19d8512daf3bb9ed92050b70f84eaf90e65dfef7d17f550849e13ca6c4e200"

  url "https://github.com/tmcinerney/Chromie/releases/download/v#{version}/Chromie-#{version}-macOS.dmg"
  name "Chromie"
  desc "Lore-grounded World of Warcraft companion overlay"
  homepage "https://github.com/tmcinerney/Chromie"

  depends_on macos: :sonoma

  app "Chromie.app"

  zap trash: [
    "~/Library/Application Support/Chromie",
    "~/Library/Preferences/sh.trav.chromie.plist",
    "~/Library/Saved Application State/sh.trav.chromie.savedState",
  ]
end
