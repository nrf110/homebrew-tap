class Tt < Formula
  desc "Terminal-UI test runner for polyglot projects"
  homepage "https://github.com/nrf110/test-term"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.3.0/tt_0.3.0_darwin_amd64.tar.gz"
      sha256 "5baada99a2b283963b22694fd5506b042c4e69e11dd1f3f1c9559d5065e33df2"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.3.0/tt_0.3.0_darwin_arm64.tar.gz"
      sha256 "b27bee14b0dc49daa265c755374c7674533c713398e589c70dbc77227c0ae184"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.3.0/tt_0.3.0_linux_amd64.tar.gz"
      sha256 "e100817e514385378a91ba7873b87017a003577c020293fb48d19588d762db95"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.3.0/tt_0.3.0_linux_arm64.tar.gz"
      sha256 "a7e25b07c78feba9774a4072f7aa5e072dcf5f8d23d605b599ac8594d60e0a0e"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    assert_match "tt 0.3.0", shell_output("#{bin}/tt --version")
  end
end
