class Neko < Formula
  desc "Terminal music player"
  homepage "https://github.com/FLT18355/neko"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.3/neko-v0.3.3-linux-x86_64.tar.gz"
  sha256 "9c144a79c4b1a9d937038190b4aec65b5033ceeea5cc86c0283e8a5984ffa76d"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.3/neko-v0.3.3-macos-aarch64.tar.gz"
    sha256 "38024b2bd9601d2e1b63f66a079ef8aa04316c04bd7e90d9bdaf83717d080c1c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/neko/releases/download/v0.3.3/neko-v0.3.3-linux-aarch64.tar.gz"
    sha256 "1de832726874349e112b61756a2881b7c4d16bf5167875966bcaaac445cad816"
  end

  def install
    bin.install Dir["**/neko"].first
  end

  test do
    assert_path_exists bin/"neko"
  end
end
