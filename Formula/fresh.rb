class Fresh < Formula
  desc "Modern terminal-based text editor with plugin support"
  homepage "https://github.com/sinelaw/fresh"
  license "GPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.13/fresh-editor-x86_64-apple-darwin.tar.xz"
      sha256 "d6fde84be3dd1d518d4178ec4a0f6ece4ef01de05d4c588101de7b608738912f"
    end
    on_arm do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.13/fresh-editor-aarch64-apple-darwin.tar.xz"
      sha256 "89a8929dda6c8cecf57f48f233339c35b06915232432720ed659ef28b9fae738"
    end
  end

  on_linux do
    on_intel do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.13/fresh-editor-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2908aaf27ed8f388830f64d83b3172dc636018f6f2353f4e8bbd8ee0ce630975"
    end
    on_arm do
      url "https://v4.gh-proxy.org/https://github.com/sinelaw/fresh/releases/download/v0.5.13/fresh-editor-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b0040b2cf54bf77d225bc0fa319fb6459ed6d0ffcc4d1bd87354d55223ac73b0"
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

