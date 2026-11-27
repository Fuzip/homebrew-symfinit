class Symfinit < Formula
  desc "CLI installer that scaffolds a new Symfony project pre-configured with Docker"
  homepage "https://github.com/Fuzip/symfinit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.5/symfinit-macos-aarch64"
      sha256 "0ad3acb46a999ffc6454dec70d764a20fd5158fc9761427fae3d9433d9ee0f32"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.5/symfinit-macos-x86_64"
      sha256 "d405294f9c0674d3fca2c9addc05206e3ce9596736bb5017950bd0a745cbf23d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.5/symfinit-linux-aarch64"
      sha256 "4490008e891a0310493be47625d150c5570c57269e3eb07fbd8f136350f7affe"
    end
    on_intel do
      url "https://github.com/Fuzip/symfinit/releases/download/v1.0.5/symfinit-linux-x86_64"
      sha256 "2d1a1544d797c015736acb212b3ba70aed3d9f3e66b804275f4fb3529c76bec1"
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
