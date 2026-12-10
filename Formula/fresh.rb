class Fresh < Formula
  desc "Modern terminal-based text editor with plugin support"
  homepage "https://github.com/sinelaw/fresh"
  license "GPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.11/fresh-editor-x86_64-apple-darwin.tar.xz"
      sha256 "8913a76994373d3886809972670b4e864025726f621f54aa95658c38fd15c246"
    end
    on_arm do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.11/fresh-editor-aarch64-apple-darwin.tar.xz"
      sha256 "25e98007fdc390850ea9137bf6c2c9065cb961d839a397ff3af404885cb6e594"
    end
  end

  on_linux do
    on_intel do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.11/fresh-editor-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d241a4380cc9e0b9f4361b6b1d1194c907f705ab00cedd156bd586e2c8263adc"
    end
    on_arm do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.11/fresh-editor-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3e61dd5fed040360b92c0d272728f8be97e0bdc6f02f392ca19640e9c1b8a6e8"
    end
  end

  def install
    bin.install "fresh"
    (prefix/"share/fresh").mkpath
    (prefix/"share/fresh/install-receipt.toml").write <<~RECEIPT
      schema = 1
      channel = "homebrew"
      version = "#{version}"
      package_name = "fresh-editor"
      managed = true
      self_update = false

      [hints]
      formula = "fresh"
      tap = "sinelaw/homebrew-fresh"
    RECEIPT
  end

  test do
    system "#{bin}/fresh", "--version"
  end
end

