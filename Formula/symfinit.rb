class Symfinit < Formula
  desc "CLI installer that scaffolds a new Symfony project pre-configured with Docker"
  homepage "https://github.com/Fuzip/symfinit"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.0/symfinit-macos-aarch64"
      sha256 "eeaef68995a26178304175f4e3528060e5ea8a0b2c201efc7be4c072aac5dc85"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.0/symfinit-macos-x86_64"
      sha256 "0c2ea1df11f9d53b6fac83101986b063d6980b1d8c34b3832ad2e467de231195"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.0/symfinit-linux-aarch64"
      sha256 "b6170ca0e91effccfb08993a0dd44d6c352d7a31d69d774a8214a3679d9484c8"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.0/symfinit-linux-x86_64"
      sha256 "9b653bc10940854eb8eab0db3933552c40fa6e3fc1c4c1d163a26d4daf7110d1"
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
