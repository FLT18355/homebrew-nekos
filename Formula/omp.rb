class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.4/omp-linux-arm64", using: :nounzip
    sha256 "b203832b7a232d50148c4e7b070fb897a09156f1bc9a13111525491c90c59ef6"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.4/omp-linux-x64", using: :nounzip
    sha256 "4dd0a99606debdb0cc3bf374583ef687216cf977837d06c6d3cc998ce550f9f6"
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