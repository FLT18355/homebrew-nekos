class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.3/gxt-1.5.3-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "3ad060b6f139d1c4f58e52250c284bb4b01c73ca82d32573637350f064e1d560"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.5.3/gxt-1.5.3-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "8d7b62c54e5d4b0bf70a5c7f467d400a495b8e9c9a8f777bcb7986efefb7a963"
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
