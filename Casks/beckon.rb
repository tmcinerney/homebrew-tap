cask "beckon" do
  version "0.12.0"
  sha256 "5d8d1a6046ebbc48c7cc7fe8e9b28bf9f71f56d5129bd5336b8db0803898c784"

  url "https://github.com/tmcinerney/beckon/releases/download/v#{version}/Beckon-#{version}.zip"
  name "Beckon"
  desc "Bind Creator Micro 2 keys to Mac shortcuts and agent sessions"
  homepage "https://github.com/tmcinerney/beckon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Beckon.app"
  binary "#{appdir}/Beckon.app/Contents/Helpers/beckonctl"

  zap :not_required

  caveats <<~EOS
    Open Beckon.app to set up your pad. If you used the Rust version,
    keep its configuration for rollback and review your bindings and
    device permissions in the new app.

    For optional command-line access, use Device → Allow command-line access.
    The Beckon Swift skill is bundled in Contents/Resources/skills/beckon-swift.
  EOS
end
