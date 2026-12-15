class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.6.1/omp-linux-arm64", using: :nounzip
    sha256 "c0c5c4c24bbfb9134e600f4514e52ed91bd5e86d2f45cb225aeac5272dc544a7"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.6.1/omp-linux-x64", using: :nounzip
    sha256 "ce184ced5af38482d20be7ae5dabe8080ef175e30c1befe7cd6667887bd255a3"
  end

  def install
    if OS.mac?
      odie "omp is only supported on Linux."
    end

    # 暴力搜索整个 staging 目录下的所有文件，找出那个真正的二进制大文件
    # 既然它是单文件下载，Homebrew 怎么重命名的无所谓，我们找最大的那个文件
    files = Dir["**/*"].select { |f| File.file?(f) }
    
    if files.empty?
      raise "Could not find any files in staging: #{Dir['**/*'].inspect}"
    end
    
    # 按文件大小降序排列，下载的二进制肯定最大
    largest_file = files.max_by { |f| File.size(f) }

    # 直接把它安装成 omp
    bin.install largest_file.to_s => "omp"
  end

  def test
    assert_path_exists bin/"omp"
  end
end