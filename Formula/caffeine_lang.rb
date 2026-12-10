class CaffeineLang < Formula
  desc "Caffeine programming language"
  homepage "https://caffeine-lang.run"
  license "GPL-3.0-only"
  version "6.4.2"

  # Platform-specific downloads — binaries hosted on the caffeine repo
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.2/caffeine-6.4.2-macos-x64.tar.gz"
    sha256 "8eb909333f7d858e7f508e386d55f23aa22195d9715b172823881fa5bacda52b"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.2/caffeine-6.4.2-macos-arm64.tar.gz"
    sha256 "f14dbc39184abd6f4c729f0db50bd3b4269dbc167aac1ded8a5018760beb433b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.2/caffeine-6.4.2-linux-x64.tar.gz"
    sha256 "c0d313c46dd5f173f74b9f7ff5d751769b497656d2d6724f3bd42c8a5ee0717a"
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
