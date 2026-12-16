class Tunshare < Formula
  desc "VPN sharing TUI for macOS"
  homepage "https://github.com/kumamaki/tunshare"
  license "MIT"
  version "0.5.0"

  depends_on :macos

  on_arm do
    url "https://github.com/kumamaki/tunshare/releases/download/v0.5.0/tunshare-0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "e192cfb63bd4e2e9ef4fc928510de0a0ca841188c6bd9ac61cc4d18ca24595e8"
  end

  on_intel do
    url "https://github.com/kumamaki/tunshare/releases/download/v0.5.0/tunshare-0.5.0-x86_64-apple-darwin.tar.gz"
    sha256 "07a1b00f7387d573277bf0db7cf99cc0529c4f0f907007ce5a5045bbd65b68ee"
  end

  def install
    bin.install "tunshare"
    doc.install "README.md", "CHANGELOG.md", "LICENSE"
  end

  def caveats
    <<~CAVEATS
      tunshare requires root privileges to modify the packet filter:
        sudo tunshare

      Optional: install dnsmasq for DHCP on connected devices:
        brew install dnsmasq
    CAVEATS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tunshare --version")
  end
end
