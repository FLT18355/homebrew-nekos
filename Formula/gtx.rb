class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.0.13/gxt-1.0.13-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "b5466d55eb9c8f14b3837e0469d239376dd5afd441f0065d864f14a28c63948b"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.0.13/gxt-1.0.13-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "9e1bad632427fc97b37713604b2f48f4e8af2b3870433047e6f26386c8091d15"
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
