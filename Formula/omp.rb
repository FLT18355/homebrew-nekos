class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.8/omp-linux-arm64", using: :nounzip
    sha256 "d128c400158977a65a95f9de48f852ffd85e3d75ad96a3aa42c91acf4b3c0c7d"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.4.8/omp-linux-x64", using: :nounzip
    sha256 "b1e7f6ef160ff8db2795ea34086a4f147909baa7dc57752845edd3a5276b8631"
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