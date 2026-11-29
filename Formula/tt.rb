class Tt < Formula
  desc "Terminal-UI test runner for polyglot projects"
  homepage "https://github.com/nrf110/test-term"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.5.0/tt_0.5.0_darwin_amd64.tar.gz"
      sha256 "4040ddd1eb200857b5c4f69b70e67448c8ef501e947a3e19577efba41f61ce70"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.5.0/tt_0.5.0_darwin_arm64.tar.gz"
      sha256 "14c08c027cb47427e16cc63af852588da188a6e91f3ae32db497a5589321ef58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nrf110/test-term/releases/download/v0.5.0/tt_0.5.0_linux_amd64.tar.gz"
      sha256 "0f8a51f76951eb7b8b013eff697bfd61a605e34f31d3d39cf882f6cd5195bfad"
    end
    on_arm do
      url "https://github.com/nrf110/test-term/releases/download/v0.5.0/tt_0.5.0_linux_arm64.tar.gz"
      sha256 "efbc87fd984cdc2654459b3093abcb8fa46733974d09d3a647f0aaf560264535"
    end
  end

  def install
    bin.install "tt"
  end

  test do
    assert_match "tt 0.5.0", shell_output("#{bin}/tt --version")
  end
end
