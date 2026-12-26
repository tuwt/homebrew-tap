class CookieSync < Formula
  desc "Extract local browser cookies via rookie-cookies and inject into agent-browser or playwright-cli"
  homepage "https://github.com/tuwt/cookie-sync"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tuwt/cookie-sync/releases/download/v0.1.0/cookie-sync-aarch64-apple-darwin.tar.gz"
      sha256 "d78ed608827e155149955027c21ba07ff8c1718d5a2f93e278bf00d8ece195f2"
    else
      url "https://github.com/tuwt/cookie-sync/releases/download/v0.1.0/cookie-sync-x86_64-apple-darwin.tar.gz"
      sha256 "5fac434c0f6b628423a595d9424bafb346dcd64e9e9a6944fcf55e87561ca83d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/tuwt/cookie-sync/releases/download/v0.1.0/cookie-sync-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f3e652012bf2717151b4b1f5e43a0ac7d68f537d1c3ea1eb47bc9b0940c0326"
    end
  end

  def install
    bin.install "cookie-sync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cookie-sync --version")
  end
end
