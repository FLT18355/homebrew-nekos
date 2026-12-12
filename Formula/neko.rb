class Neko < Formula
  desc "Terminal music player"
  homepage "https://github.com/FLT18355/neko"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.0/neko-v0.3.0-linux-x86_64.tar.gz"
  sha256 "61965aaff5025fcc62de165f6f29d8859cfd8c227cca1350e9919094ea3f43c5"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.0/neko-v0.3.0-macos-aarch64.tar.gz"
    sha256 "63ca5281988c7da4564aaac1e0043d15ce156f7933302a23fe62012a0970a7d5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.0/neko-v0.3.0-linux-aarch64.tar.gz"
    sha256 "2f6ceb432345a837e654e621ef9039179ad4b9a8bb9fc817f3c5231549046a0d"
  end

  def install
    bin.install Dir["**/neko"].first
  end

  test do
    assert_path_exists bin/"neko"
  end
end
