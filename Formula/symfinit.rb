class Symfinit < Formula
  desc "CLI installer that scaffolds a new Symfony project pre-configured with Docker"
  homepage "https://github.com/Fuzip/symfinit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.3/symfinit-macos-aarch64"
      sha256 "d0a30511255ae7fbcff1ac659d67f8f8503bccced79f383b82fe0d214f2db7df"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.3/symfinit-macos-x86_64"
      sha256 "3f95d21592852bf10b4b4565cc2b84734a5a001225a77aed3b9e1e8c6b71abf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.3/symfinit-linux-aarch64"
      sha256 "7b7994675471c76823e1cfc83514c165c9a9c7b910cefbf2c60fee94788eda58"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.3/symfinit-linux-x86_64"
      sha256 "353c3522a4820acda2835f52660df25357ebea371f1ab9c3a0861cfc73a24622"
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
