class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.4.2/gxt-1.4.2-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "70b1a5b7d23b399b5dadf259b9ff6656bb0bffdee00e4f83eb26ba0c346bcf30"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.4.2/gxt-1.4.2-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "6f7efb11226923b91dca6bdd40a8062a726fe58d712828a63fe17d3011bd4cf5"
  end

  def install
    odie "gtx only supports Linux." unless OS.linux?
    bin.install Dir["**/gxt"].first
    chmod 0755, bin/"gxt"
  end

  test do
    assert_path_exists bin/"gxt"
  end
end
