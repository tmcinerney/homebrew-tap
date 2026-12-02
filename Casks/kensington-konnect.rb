cask "kensington-konnect" do
  version "2.3.28"
  sha256 "136d73e6a35cd1eba475677d117f1fa3b2501dffb493e01b8de32e89e9c88aa7"

  url "https://kensingtonsoftware.azureedge.net/software/version/konnectpro/KonnectSetup.pkg",
      verified: "kensingtonsoftware.azureedge.net/"
  name "Kensington Konnect"
  desc "Customization software for Kensington trackballs and mice"
  homepage "https://www.kensington.com/software/hub/"

  depends_on macos: ">= :big_sur"

  pkg "KonnectSetup.pkg"

  uninstall pkgutil: "com.kensington.konductor2.installer",
            delete:  [
              "/Applications/Kensington Konnect™.app",
              "/Applications/.KensingtonKonnect-TB.app",
              "/Applications/.KensingtonKonnectVirCombo.app",
              "/Applications/Utilities/Kensington Konnect™ Uninstaller.app",
              "/Library/Application Support/Kensington/KensingtonKonnect",
            ]

  zap trash: [
    "~/Library/Application Support/Kensington Konnect*",
    "~/Library/Preferences/com.kensington.konnectpro.plist",
    "~/Library/Saved Application State/com.kensington.konnectpro.savedState",
  ]
end
