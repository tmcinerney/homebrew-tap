class Devdeck < Formula
  desc "Terminal dashboard and CLI for every running devenv stack"
  homepage "https://github.com/tmcinerney/devdeck"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release binaries; the macOS ones are signed and notarized.
  on_macos do
    on_arm do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.1.0/devdeck-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1f051dda1a563eb71bab1d28a2566bf931cb98e4090bcd4fc7a0f82e94d5f489"
    end
    on_intel do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.1.0/devdeck-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9941c5f453fba79903587dd27286b7c1189d16aa532294559365ab7e1d6c809d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.1.0/devdeck-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1833fbd3d1e72ca3e2fe95535f87a44add65414f239534b5ec09a7273e35766d"
    end
    on_intel do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.1.0/devdeck-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5d71a391965381fb5d3c77513c3ea92acb0804520e8fb17fbabcca3f8f42db3"
    end
  end

  def install
    bin.install "devdeck"
    generate_completions_from_executable(bin/"devdeck", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devdeck --version")
    assert_match "devdeck", shell_output("#{bin}/devdeck skill")
  end
end
