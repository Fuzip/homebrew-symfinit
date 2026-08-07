class Symfinit < Formula
  desc "CLI installer that scaffolds a new Symfony project pre-configured with Docker"
  homepage "https://github.com/Fuzip/symfinit"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.2/symfinit-macos-aarch64"
      sha256 "c86dcd1a2dc9624e4fae9658faea8b89860d190a4bcb95be3ba4851e42fffef8"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.2/symfinit-macos-x86_64"
      sha256 "bfee23704b4f7f1c6b1e05da509350c5d339045383d1e09021596beb6543718b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.2/symfinit-linux-aarch64"
      sha256 "51d3f22489076ccff3239e8ef6df287c6025cf4f9766ea703530eeebeb584320"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.2/symfinit-linux-x86_64"
      sha256 "536863446008ed212ba3561bf432298bf37322a08bd8e6bf392e53d09db590da"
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
