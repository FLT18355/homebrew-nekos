class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.1.2/gxt-1.1.2-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "79952d889f77cf6a5b4cba93203b86b9ba069c380096235af5fdb9198909da3a"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.1.2/gxt-1.1.2-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "2ec2fdee1c619958f1bb5a364855706122ef377cfc8f11f1bc21abecdf1738d2"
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
