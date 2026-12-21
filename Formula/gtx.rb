class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.4.1/gxt-1.4.1-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "af10016fc0f8692df64ff954936b2f30054bbb9ebc25dd34742b69b0ab66db9e"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.4.1/gxt-1.4.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "89337342e1bf9a1aad1b5b6de0caa89b3aba7967a76b5c0c3270b425b18648f4"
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
