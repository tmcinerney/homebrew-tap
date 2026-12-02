cask "razer-synapse" do
  version "4.4.25"
  sha256 "51f6f67e88698c7852196f2e5840a4e0c0284df17e935f60bb7d6a24728085cd"

  url "https://dl.razerzone.com/drivers/Synapse4/mac/RazerSynapseInstaller.pkg",
      verified: "dl.razerzone.com/"
  name "Razer Synapse"
  desc "Configuration software for Razer mice and peripherals"
  homepage "https://www.razer.com/synapse-4-mac"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  pkg "RazerSynapseInstaller.pkg"

  uninstall pkgutil: [
              "com.razer.install.SynapseInstall",
              "com.razer.install.ChromaInstall",
              "com.razer.install.EngineInstall",
            ],
            delete:  [
              "/Applications/Razer Synapse.app",
              "/Applications/Razer Chroma.app",
              "/Applications/Razer Uninstaller.app",
              "/Library/Application Support/Razer",
            ]

  zap trash: [
    "~/Library/Application Support/Razer*",
    "~/Library/Preferences/com.razer.*.plist",
    "~/Library/Saved Application State/com.razer.*.savedState",
  ]
end
