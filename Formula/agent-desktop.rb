class AgentDesktop < Formula
  desc "Rust computer-use daemon, CLI, and MCP server for macOS and Linux"
  homepage "https://github.com/syz51/agent-desktop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.2/agent-desktop-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "4683158dc1b093ed7aa0ac8e426e1b149b1325d5549ddd35066513d8e5434104"
    end
    on_intel do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.2/agent-desktop-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "271ff4784db58c2ec6b3379023bbe9df207fc553b1548a2257b0f6bd55cd5306"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.2/agent-desktop-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3f50df9d8dcf35ec3d0a9cb4cbaf72225e42259dbe3b4aefebe089556ff6fe6"
    end
    on_intel do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.2/agent-desktop-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "178ab837bb4582d4b9960827f590078af34d9ec5a8f07ac00a5499878ca91556"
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
    assert_match "desktop 0.4.2", shell_output("#{bin}/desktop --version")
    assert_match "desktopd 0.4.2", shell_output("#{bin}/desktopd --version")
    assert_match "Usage:", shell_output("#{bin}/desktop --help")
    assert_match "Usage:", shell_output("#{bin}/desktopd --help")
  end
end
