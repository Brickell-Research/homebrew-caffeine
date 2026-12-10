class CaffeineLang < Formula
  desc "Caffeine programming language"
  homepage "https://caffeine-lang.run"
  license "GPL-3.0-only"
  version "6.4.0"

  # Platform-specific downloads — binaries hosted on the caffeine repo
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.0/caffeine-6.4.0-macos-x64.tar.gz"
    sha256 "8f15125cd7db35e1690d92d4b184132d9bcaa7a6cc23d3c5475955a91102cd02"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.0/caffeine-6.4.0-macos-arm64.tar.gz"
    sha256 "6b1ac7bfd5a0fd974a131c45c588796bc0eada29738a712df1b45c38611ec47b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.0/caffeine-6.4.0-linux-x64.tar.gz"
    sha256 "0e55210f3cf706cc5250d64dea88401ea8e08d17c3e8020b850b8e141f732264"
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      bin.install "caffeine-#{version}-macos-x64" => "caffeine"
    elsif OS.mac? && Hardware::CPU.arm?
      bin.install "caffeine-#{version}-macos-arm64" => "caffeine"
    elsif OS.linux? && Hardware::CPU.intel?
      bin.install "caffeine-#{version}-linux-x64" => "caffeine"
    end
  end

  test do
    system "#{bin}/caffeine"
  end
end
