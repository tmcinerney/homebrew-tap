class Devdeck < Formula
  desc "Terminal dashboard and CLI for every running devenv stack"
  homepage "https://github.com/tmcinerney/devdeck"
  version "0.5.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release binaries; the macOS one is universal, signed and notarized.
  on_macos do
    url "https://github.com/tmcinerney/devdeck/releases/download/v0.5.0/devdeck-v0.5.0-universal-apple-darwin.tar.gz"
    sha256 "5707025fb8482e5727202adda74678855b89e8c544186ab3190f1b82f2b601c3"
  end

  on_linux do
    on_arm do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.5.0/devdeck-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a7c4322ac4333d42b18a635931a7cad67f9e6657cf9682dacda8161006bd0f6"
    end
    on_intel do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.5.0/devdeck-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c93f7d77d73c4a182ea263c7a0eb46ac715cddfcf93533c14413a23d93a5898d"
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
