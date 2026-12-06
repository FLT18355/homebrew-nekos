class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.7/omp-linux-arm64", using: :nounzip
    sha256 "494bce0722a53ebf7e48e16c6adc0c86740b598cafb3a7e90fd1898e4b11af14"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.7/omp-linux-x64", using: :nounzip
    sha256 "74587bb885e02a175dd1b1764673ec3b7b4ae3eaefd157fdfb1caed672d57276"
  end

  def install
    if OS.mac?
      odie "omp is only supported on Linux."
    end
    
    # 使用 Dir 配合通配符，无视 Homebrew 添加的 SHA 前缀
    if Hardware::CPU.arm?
      bin.install Dir["*omp-linux-arm64*"].first => "omp"
    else
      bin.install Dir["*omp-linux-x64*"].first => "omp"
    end
    
    chmod 0755, bin/"omp"
  end

  test do
    assert_path_exists bin/"omp"
  end
end