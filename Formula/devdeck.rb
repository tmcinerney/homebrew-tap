class Devdeck < Formula
  desc "Terminal dashboard and CLI for every running devenv stack"
  homepage "https://github.com/tmcinerney/devdeck"
  version "0.7.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release binaries; the macOS one is universal, signed and notarized.
  on_macos do
    url "https://github.com/tmcinerney/devdeck/releases/download/v0.7.0/devdeck-v0.7.0-universal-apple-darwin.tar.gz"
    sha256 "ad1ae059ca7e80326ff79a0ba6902e93d7d76f6982828415af7c93652752a063"
  end

  on_linux do
    on_arm do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.7.0/devdeck-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad298752d0c22d1d381eb3a3f44df1c9d40b527fecf23267eedcd87cb4ef2cec"
    end
    on_intel do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.7.0/devdeck-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89e46fba024fca66805badb59bc3b3a4b78c8777cd4b9c70e03759c1e45ccc3d"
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
