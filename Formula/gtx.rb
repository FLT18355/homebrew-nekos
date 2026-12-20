class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.4.0/gxt-1.4.0-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "0cbe0b6865778bbb8a3dda8aaca6342a737225bf8b949f3a2aa7ea6035c0bc53"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.4.0/gxt-1.4.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "28199ebd8f7a9355ab23b2ba70c8fcdecc12572a6f9503b31325222fb2217d44"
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
