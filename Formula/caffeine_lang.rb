class CaffeineLang < Formula
  desc "Caffeine programming language"
  homepage "https://caffeine-lang.run"
  license "GPL-3.0-only"
  version "6.4.1"

  # Platform-specific downloads — binaries hosted on the caffeine repo
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.1/caffeine-6.4.1-macos-x64.tar.gz"
    sha256 "95643eeb064b539216cfc93c23c14ee91a0709bc1806d7e88675a3ef6790dfa5"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.1/caffeine-6.4.1-macos-arm64.tar.gz"
    sha256 "aee40f948f8ffab07fdda25e87483810e0ffcc96af9a017fcb5921c9d6ae851a"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Brickell-Research/caffeine/releases/download/v6.4.1/caffeine-6.4.1-linux-x64.tar.gz"
    sha256 "5cbd6affbc538e0931928466171385ff79d9bd1e885b542e04d2651297c54491"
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
