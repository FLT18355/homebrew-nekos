class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.0/gxt-1.5.0-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "fc1fdd53eb9b812d256cbcbdaa02ea807968a5bf5d6087e3b239935f2f191b86"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.0/gxt-1.5.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "70ad5e0d0f609df77fd5921918cba1f48696b04fc0245b17a96ecd39cd73ab9f"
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
