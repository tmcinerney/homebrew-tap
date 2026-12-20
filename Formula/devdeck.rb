class Devdeck < Formula
  desc "Terminal dashboard and CLI for every running devenv stack"
  homepage "https://github.com/tmcinerney/devdeck"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release binaries; the macOS one is universal, signed and notarized.
  on_macos do
    url "https://github.com/tmcinerney/devdeck/releases/download/v0.3.0/devdeck-v0.3.0-universal-apple-darwin.tar.gz"
    sha256 "a5ef7539af289dae00a16b0d5cea32cb0c97af24343a96865a7aecc703d959a3"
  end

  on_linux do
    on_arm do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.3.0/devdeck-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0be1d80015ca084e57b5ab0a3ddded416e67d9a358892b560254b63d37370b0f"
    end
    on_intel do
      url "https://github.com/tmcinerney/devdeck/releases/download/v0.3.0/devdeck-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2252d6d5275448307ce394d79cc39d69b75febd6587179cea1a398d4e092c17"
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
