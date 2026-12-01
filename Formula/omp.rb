class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-linux-x64"
  sha256 "2f1c455f5c29d349608971fbb0f2b188e94868924fd447ef5107ac43209463f5"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-linux-arm64"
    sha256 "3a4a9be722fcec4831627c53afa1fc69ab18cbe8f3a98b1f3a8b5122425ddec4"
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
