class PurrCanary < Formula
  desc "Transcribe audio files and URLs on this computer"
  homepage "https://github.com/gaetschwartz/purr"
  version "0.1.0-canary.371"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/gaetschwartz/purr/releases/download/canary-0.1.0-canary.371/purr-cli-macos-arm64-metal.tar.gz"
    sha256 "0e5e8042c7745a3c932d70bddc79e531acea3c37b209db5aa8d687ffe13b7386"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/gaetschwartz/purr/releases/download/canary-0.1.0-canary.371/purr-cli-linux-x64-vulkan.tar.gz"
    sha256 "6c4f61bc135cde72d0450bee16b83b346b6d60c1ea06f7dc3e6765d39f0a5f68"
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
