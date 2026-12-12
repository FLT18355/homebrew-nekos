class Neko < Formula
  desc "Terminal music player"
  homepage "https://github.com/FLT18355/neko"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.1/neko-v0.3.1-linux-x86_64.tar.gz"
  sha256 "69adfd89a29cb6d30666fe25b0797163ca339cd013085c532cbaca706cf8aed1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.1/neko-v0.3.1-macos-aarch64.tar.gz"
    sha256 "a6468b375c2b07fac56245eaff27417245aa8bf83a86d30d1e297f23a40f996c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.1/neko-v0.3.1-linux-aarch64.tar.gz"
    sha256 "ea7450d0a12666e1865a0c6e44f4a7c286fa3e0b0d3d8a85d88e2d926b361afe"
  end

  def install
    bin.install Dir["**/neko"].first
  end

  test do
    assert_path_exists bin/"neko"
  end
end
