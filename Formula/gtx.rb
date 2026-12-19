class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.3.1/gxt-1.3.1-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "c3e765e3ed1c256e91b3ed4c32437b35d57479af9eeaaf7e7b0ee074ffd1d773"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.3.1/gxt-1.3.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e47f24054e498843a325b97f15737fa5086d396d366a2ede19a16dd3b3796bee"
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
