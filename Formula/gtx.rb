class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.4/gxt-1.5.4-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "ab814461f0fc299525e2bb29303ad9c3904542d0290d25c1b603d222ed949df0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.4/gxt-1.5.4-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "4c82e7ebd9627faf26277dfa8546a10e878a22e90fc7e44732bc3b895f3dc945"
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
