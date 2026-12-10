class Anv < Formula
  desc "Share secrets with local AI coding agents without pasting them into chat"
  homepage "https://github.com/RoyRoki/anv-cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RoyRoki/anv-cli/releases/download/v0.3.1/anv-darwin-arm64.tar.gz"
      sha256 "332d0fce6f8d5101cbfbfb6c12779d5920b65af47ba3ab5880ab4d69c3f70fe3"
    else
      url "https://github.com/RoyRoki/anv-cli/releases/download/v0.3.1/anv-darwin-amd64.tar.gz"
      sha256 "02527bda98de877a30d4223b66e6cf18d34f17293ec3cd836b4c166a5b256945"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RoyRoki/anv-cli/releases/download/v0.3.1/anv-linux-arm64.tar.gz"
      sha256 "18b60b4570d05b16125d49b509a3a01e91d5226969a63785d951ddbee180a522"
    else
      url "https://github.com/RoyRoki/anv-cli/releases/download/v0.3.1/anv-linux-amd64.tar.gz"
      sha256 "af89c6eb1c5676680c0a27205cd6e0b3da670376bd23a75540e83f5b27658d23"
    end
  end

  def install
    bin.install "anv"
  end

  test do
    assert_match "share secrets with a local agent", shell_output("#{bin}/anv help")
  end
end
