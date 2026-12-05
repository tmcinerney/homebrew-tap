cask "chromie" do
  version "0.1.0"
  sha256 "5662695a36a5e4d766461ad41a2653fe368f25fe223f1185837ae19361fc66c9"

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
