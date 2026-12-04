class PurrCanaryCuda < Formula
  desc "Transcribe audio files and URLs on this computer (with CUDA)"
  homepage "https://github.com/gaetschwartz/purr"
  version "0.1.0-canary.370"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  url "https://github.com/gaetschwartz/purr/releases/download/canary-0.1.0-canary.370/purr-cli-linux-x64-all.tar.gz"
  sha256 "1da635e00fff7a4279806b3506062a3186a4d2c1820d1f7f8328822d1fd9777c"

  livecheck do
    skip "Rolling canary, republished by CI on every build"
  end

  conflicts_with "purr-canary", because: "both install a `purr` binary"
  conflicts_with "purr", because: "both install a `purr` binary"
  conflicts_with "purr-cuda", because: "both install a `purr` binary"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"purr"
  end

  def caveats
    <<~EOS
      This build adds the CUDA libraries, so the download is large, and it needs an NVIDIA driver to use them.
    EOS
  end

  test do
    system bin/"purr", "--version"
  end
end
