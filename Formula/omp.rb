class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.5/omp-linux-arm64", using: :nounzip
    sha256 "36a160d63a9409cc2d255355d66e120918f33db7246183e7d302312260db85dd"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.5/omp-linux-x64", using: :nounzip
    sha256 "2c43c6c31b363462bd03127f29a9ae6a855d9ebb678680f076b34dfd253bb7f0"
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