class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.0.12/gxt-1.0.12-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "b5e254a53392a790c45d35fcfecd271310b7e5df9d850be3ad3a0c92c23271d7"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.0.12/gxt-1.0.12-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e921ab77b17b65c2954e34c64a8c68caa22b5349d51f1fa8aefbe26a48985515"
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
