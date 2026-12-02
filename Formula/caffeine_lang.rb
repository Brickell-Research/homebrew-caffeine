class CaffeineLang < Formula
  desc "Caffeine programming language"
  homepage "https://caffeine-lang.run"
  license "GPL-3.0-only"
  version "6.3.4"

  # Platform-specific downloads — binaries hosted on the caffeine repo
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.3.4/caffeine-6.3.4-macos-x64.tar.gz"
    sha256 "73c1815ffa1ffcdbecb6c11f4d0a735b9903bc6e403350abc84b8392edc14c3d"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.3.4/caffeine-6.3.4-macos-arm64.tar.gz"
    sha256 "6ba06943a4fbe19fd99ca1d5d6e13f4aafd90c6b6fd7cc7d14deea8f620b956c"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.3.4/caffeine-6.3.4-linux-x64.tar.gz"
    sha256 "3245f72746debd9ec81c2a7ff9dcc429016d95709d870fecd53bf45e123764a6"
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
