class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.1.0/gxt-1.1.0-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "ef1fc5a2cc859b8e0ab85f49edaaccbdaeb81d417c66a9991f8966cdf0d69059"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.1.0/gxt-1.1.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d3bffe5cc218622e2ae084b43121e24f9a48797c165d3227ecf333e988b84c67"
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
