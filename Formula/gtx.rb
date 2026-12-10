class Gtx < Formula
  desc "Terminal GitHub workbench built on ratatui and crossterm"
  homepage "https://github.com/FLT18355/gitx-tui"
  url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.2.0/gxt-1.2.0-x86_64-unknown-linux-gnu.tar.gz"
  sha256 "9e9435c72caea98072dc5ac921cb69e398f560bc1c8ce1e53717818bf0c3743d"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/FLT18355/gitx-tui/releases/download/v1.2.0/gxt-1.2.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "73ba6e0817a051082aa19a57407278e7fdcb9386b8266d03de7282f7ac52f0af"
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
