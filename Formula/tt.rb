class Tt < Formula
  desc "Terminal-UI test runner for polyglot projects"
  homepage "https://github.com/nrf110/test-term"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.4.0/tt_0.4.0_darwin_amd64.tar.gz"
      sha256 "8c36ba5908847eb998b0a46c064222a96de054e0cd3dc869aa01cba14e6b0594"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.4.0/tt_0.4.0_darwin_arm64.tar.gz"
      sha256 "46e024cb86f8ba41afd76c87fb4d6040b8596377ff8282734f6eb1fd4e69c421"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.4.0/tt_0.4.0_linux_amd64.tar.gz"
      sha256 "4b070f4f29b2e9d7ea225ddcb0069bd15469dd2c74c67b00cdda4598f1e4c77a"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.4.0/tt_0.4.0_linux_arm64.tar.gz"
      sha256 "16c32b7945dab9436c0f6bdd343a4e740765244a6994030938e4b3c95b353967"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    assert_match "tt 0.4.0", shell_output("#{bin}/tt --version")
  end
end
