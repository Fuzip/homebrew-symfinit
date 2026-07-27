class Symfinit < Formula
  desc "CLI installer that scaffolds a new Symfony project pre-configured with Docker"
  homepage "https://github.com/Fuzip/symfinit"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.1/symfinit-macos-aarch64"
      sha256 "30d542c88542a9a3289e9c7d5c1397d994fbc431d4e7b099fc7830c03c73cfe2"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.1/symfinit-macos-x86_64"
      sha256 "1bd52eb79fed42dd591c31f110ef6fd88cb629dec7ff7650378f62a012d067d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.1/symfinit-linux-aarch64"
      sha256 "ab8496413eed3e7b31769b0b6accaba33f991c9c655cb76237ab579712b219f6"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.1/symfinit-linux-x86_64"
      sha256 "d6ed4f6c0d8a228d1586b2325c72bd8875bb058aa9e37c503c9e65157ba8ced7"
    end
  end

  def install
    binary = Dir["symfinit-*"].first
    chmod 0755, binary
    bin.install binary => "symfinit"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/symfinit --version")
  end
end
