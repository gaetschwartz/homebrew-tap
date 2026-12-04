class PurrCanary < Formula
  desc "Transcribe audio files and URLs on this computer"
  homepage "https://github.com/gaetschwartz/purr"
  version "0.1.0-canary.370"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/gaetschwartz/purr/releases/download/canary-0.1.0-canary.370/purr-cli-macos-arm64-metal.tar.gz"
    sha256 "85a96a1a9c6f7a22d8db9c5ea41e13315a29ab04fd5d0988a8d2b14daccf02b6"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/gaetschwartz/purr/releases/download/canary-0.1.0-canary.370/purr-cli-linux-x64-vulkan.tar.gz"
    sha256 "a608e4b9adbb85511af12562e0563450801db962305e384bd7099739be5f5a3f"
  end

  livecheck do
    skip "Rolling canary, republished by CI on every build"
  end

  conflicts_with "purr-canary-cuda", because: "both install a `purr` binary"
  conflicts_with "purr", because: "both install a `purr` binary"
  conflicts_with "purr-cuda", because: "both install a `purr` binary"

  def install
    libexec.install Dir["*"]
    if OS.linux?
      bin.install_symlink libexec/"purr"
    else
      bin.write_exec_script libexec/"purr"
    end
  end

  test do
    system bin/"purr", "--version"
  end
end
