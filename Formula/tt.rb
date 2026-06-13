class Tt < Formula
  desc "Terminal-UI test runner for polyglot projects"
  homepage "https://github.com/nrf110/test-term"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.2/tt_0.1.2_darwin_amd64.tar.gz"
      sha256 "f069581badd883e497c93628c1f5c572ed36061cac2795745ff14d01cf2fb87c"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.2/tt_0.1.2_darwin_arm64.tar.gz"
      sha256 "e686acd95dabdeb284931fdbad17c49373ed3be4d28ef1344e4f507612c36695"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.2/tt_0.1.2_linux_amd64.tar.gz"
      sha256 "03ce8537b9e9cd9eef63c7ea2200e38b6ad88a28d3a184cfa3419712ba80c5b6"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.2/tt_0.1.2_linux_arm64.tar.gz"
      sha256 "8c756c40f4c7b674acd7e030aecd7d800404ee14344a92bb8b1950dbfce7de35"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    assert_match "tt 0.1.2", shell_output("#{bin}/tt --version")
  end
end
