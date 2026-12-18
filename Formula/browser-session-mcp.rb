class BrowserSessionMcp < Formula
  desc "Isolated, long-lived Chrome sessions for AI agents over MCP"
  homepage "https://github.com/xav-ie/browser-session-mcp"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.4/browser-session-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "9bea97013e11702127dcce600e9e1547ad29a9c2761943dce6f830281c6d3b53"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.4/browser-session-v0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa19911e9db5c99dc13b7ae0d14653b35b8877ea0bed4e9d88e5ceb6de7f69b9"
    end
    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.4/browser-session-v0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3aab15629e945544384db96e0610d10e077c66bdfec7433c277ded0a27252b5a"
    end
  end

  def install
    libexec.install "browser-session", "webroot"
    # The takeover role serves the UI from TAKEOVER_WEBROOT; default it to the bundled one.
    (bin/"browser-session").write_env_script libexec/"browser-session",
      TAKEOVER_WEBROOT: "${TAKEOVER_WEBROOT:-#{libexec}/webroot}"
    pkgshare.install "systemd"
  end

  test do
    assert_match "STATE_DIR is required", shell_output("#{bin}/browser-session mcp 2>&1", 1)
  end
end
