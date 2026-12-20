cask "beckon" do
  version "0.5.0"
  sha256 "142b5c3379b873231ee8bb387bc18d794ecec2175acbfdc730045d6a82c35d2c"

  url "https://github.com/tmcinerney/beckon/releases/download/v#{version}/Beckon-#{version}.zip"
  name "Beckon"
  desc "Agent status and focus keys for macro pads such as the Creator Micro"
  homepage "https://github.com/tmcinerney/beckon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Beckon.app"
  binary "#{appdir}/Beckon.app/Contents/MacOS/beckon"

  uninstall launchctl: "sh.trav.beckond"

  zap trash: [
    "~/.config/beckon",
    "~/.local/state/beckon",
    "~/Library/Logs/beckon",
  ]

  caveats <<~EOS
    Beckon's config and LaunchAgent aren't installed by this cask. On a
    mac-config Mac, run mac-config's beckon/install.sh; on a Nix Mac, dotfiles
    manages them. Then pair with Work Louder Input:
      beckon inputkit pair --device creator-micro
  EOS
end
