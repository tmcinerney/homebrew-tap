class Devdeck < Formula
  desc "Terminal dashboard and CLI for every running devenv stack"
  homepage "https://github.com/tmcinerney/devdeck"
  version "0.6.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release binaries; the macOS one is universal, signed and notarized.
  on_macos do
    url "https://github.com/tmcinerney/devdeck/releases/download/v0.6.2/devdeck-v0.6.2-universal-apple-darwin.tar.gz"
    sha256 "354885f9f2f66575911931bd62c0122ce7bd9447d6bcff4d6cfc0dd85ffea21f"
  end

  on_linux do
    on_arm do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.6.2/devdeck-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c10ef2f45020fa3a8ec55334b983a68100c8acebbace68753758f76c948aa2d4"
    end
    on_intel do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.6.2/devdeck-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8378de1c25440c083c8b06504148997427d8a7e371f5a35241afebb0c363b3e7"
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
