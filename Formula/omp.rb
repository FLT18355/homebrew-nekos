class Omp < Formula
  desc "AI coding agent CLI (oh-my-pi)"
  homepage "https://github.com/can1357/oh-my-pi"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm?
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.6.0/omp-linux-arm64", using: :nounzip
    sha256 "dbb26b44da4a7ac87ce24fd83df46da4b735a43a9c873782c2fda9b29fb33172"
  else
    url "https://v4.gh-proxy.org/https://github.com/can1357/oh-my-pi/releases/download/v19.6.0/omp-linux-x64", using: :nounzip
    sha256 "7e2a5ce837f9924b7f7f3fbd5f74577fdccf08f97e42876d4481472e27c26d7c"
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