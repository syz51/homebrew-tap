class AgentDesktop < Formula
  desc "Rust computer-use daemon, CLI, and MCP server for macOS and Linux"
  homepage "https://github.com/syz51/agent-desktop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.11/agent-desktop-0.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "22509c2d0fa55fc70a38417c3f927bb3b586ed7f82d66fb02bab6ddf8e92434b"
    end
    on_intel do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.11/agent-desktop-0.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "ec7bfae25b8760ab4c16fbe491d8ad090e230f86eaa7a4e9d4cdc83b676bbe77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.11/agent-desktop-0.4.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2b87ef952ab5315b0dbfb1d304fe98a7d77a3274cffb6c25ad1761e7962778a"
    end
    on_intel do
      url "https://github.com/syz51/agent-desktop/releases/download/v0.4.11/agent-desktop-0.4.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d872ec6340cd579ee2f2e9ac1c4bfcf784289ec20b9d4b81475b087ccb659dc"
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
    assert_match "desktop 0.4.11", shell_output("#{bin}/desktop --version")
    assert_match "desktopd 0.4.11", shell_output("#{bin}/desktopd --version")
    assert_match "Usage:", shell_output("#{bin}/desktop --help")
    assert_match "Usage:", shell_output("#{bin}/desktopd --help")
  end
end
