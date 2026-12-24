class AgentDesktop < Formula
  desc "Rust computer-use daemon, CLI, and MCP server for macOS and Linux"
  homepage "https://github.com/syz51/agent-desktop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.13/agent-desktop-0.4.13-aarch64-apple-darwin.tar.gz"
      sha256 "cfac6305932ecc76635686c67e4e0f49183d0d1e490c17e7462bb210e48440fa"
    end
    on_intel do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.13/agent-desktop-0.4.13-x86_64-apple-darwin.tar.gz"
      sha256 "1c9f6fad810a3cfe881ab2a2f71d3ba452b3d7d819f1a8bb185d298b498e61db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.13/agent-desktop-0.4.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "586e0536d868d148796c5e43e57860362a2f93f881967e4686389c67d69b56cb"
    end
    on_intel do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.13/agent-desktop-0.4.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b13cc9b1f9582370fa16c4f10bd46c2cdb04b23340729c40e11b5ee2d656a86"
    end
  end

  def install
    bin.install "desktop"
    bin.install "desktopd"
  end

  def caveats
    <<~EOS
      `desktop` and `desktopd` are installed on PATH.
      On macOS, grant Accessibility and Screen Recording permissions before running
      `desktopd` locally, or follow the signed app bundle flow in the README to preserve
      TCC permissions across upgrades.
      Use `desktop --host <alias>` to control remote Tailscale fleet hosts.
    EOS
  end

  test do
    assert_match "desktop 0.4.13", shell_output("#{bin}/desktop --version")
    assert_match "desktopd 0.4.13", shell_output("#{bin}/desktopd --version")
    assert_match "Usage:", shell_output("#{bin}/desktop --help")
    assert_match "Usage:", shell_output("#{bin}/desktopd --help")
  end
end
