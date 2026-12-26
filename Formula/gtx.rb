class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.1/gxt-1.5.1-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "f61f22455455682d8553434d017c19c4ca04d6bd58c05d716a92e27b74943fd0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.1/gxt-1.5.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "22cb6530db96320c2363bf0c76f26a388abd62e25f7fda40d92f2eda700de590"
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
