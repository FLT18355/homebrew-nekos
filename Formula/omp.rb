class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.1/omp-linux-x64"
  sha256 "475506912c5973958ceafb8ccfb1a52ef0208a46eb37daf74b726d7faad0a9cc"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.1/omp-linux-arm64"
    sha256 "6bedfa2586156e7afdea5885c994b4f46e9b60369cb044c67d7bdca8e36af320"
  end

  def install
    if OS.mac?
      odie "omp is only supported on Linux."
    elsif Hardware::CPU.arm?
      bin.install "omp-linux-arm64" => "omp"
    else
      bin.install "omp-linux-x64" => "omp"
    end
    chmod 0755, bin/"omp"
  end

  test do
    assert_path_exists bin/"omp"
  end
end
