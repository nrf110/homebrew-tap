class Tt < Formula
  desc "Terminal-UI test runner for polyglot projects"
  homepage "https://github.com/nrf110/test-term"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.2.0/tt_0.2.0_darwin_amd64.tar.gz"
      sha256 "909c9439a71ef93d3a4f2a32e7ed855d6a61bc88a188149b8d08abb23e7a150c"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.2.0/tt_0.2.0_darwin_arm64.tar.gz"
      sha256 "41b7c89189a066e67c70c2295c81caa09b7bf0dbefc738f291957ea6082fb370"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.2.0/tt_0.2.0_linux_amd64.tar.gz"
      sha256 "17656e75919264188004f4ccee0aeb3f3164849843435647d772281f7bb609d1"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.2.0/tt_0.2.0_linux_arm64.tar.gz"
      sha256 "f28c0badc6d4a57b0d4578b877d1ed9dc9e84642184bbaf258be656cc32148ea"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    assert_match "tt 0.2.0", shell_output("#{bin}/tt --version")
  end
end
