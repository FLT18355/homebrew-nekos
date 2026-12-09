class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.9/omp-linux-arm64", using: :nounzip
    sha256 "3a7e970e4e258cf9cf2e8e0dcef7551aa1bda78525cbdbd6b04600dc8597af2a"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.9/omp-linux-x64", using: :nounzip
    sha256 "c75620e4733fb5d49cb2d0690c50758c2594bce64e6c30604b7adc3e9cb5c156"
  end

  def install
    if OS.mac?
      odie "omp is only supported on Linux."
    end
    
    if Hardware::CPU.arm?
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