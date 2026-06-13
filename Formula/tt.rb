class Tt < Formula
  desc "Terminal-UI test runner for polyglot projects"
  homepage "https://github.com/nrf110/test-term"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.1/tt_0.1.1_darwin_amd64.tar.gz"
      sha256 "ddca492c6dec67ed376f1709ac2b2914ef1361ffc0252d2e3aa0a387059b8dd8"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.1/tt_0.1.1_darwin_arm64.tar.gz"
      sha256 "187dc5bc75bc96353341a7dc0f03e8f43b5cadc367e14edadeeb6c763ee6e8d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.1/tt_0.1.1_linux_amd64.tar.gz"
      sha256 "2c445e347d0c3d56ceefbb4917c2d6b638a69e736720d5703d1a093a41cced09"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.1.1/tt_0.1.1_linux_arm64.tar.gz"
      sha256 "b84a50a05abc342786504872c35a60a239cf6ffe11ab75e9498998fa1f9f8020"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    assert_match "tt #{version}", shell_output("#{bin}/tt --version")
  end
end
