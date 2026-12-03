class BrowserSessionMcp < Formula
  desc "Isolated, long-lived Chrome sessions for AI agents over MCP"
  homepage "https://github.com/xav-ie/browser-session-mcp"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.2/browser-session-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "e29c59db7cd073f1258120f9dc0d28e944196628d7f7c1ce0761d324de04edd4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.2/browser-session-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f870bc7de0fa49106645c4230b56f768c553f3df8783eb45defff585ba48c195"
    end
    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.2/browser-session-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec1d6ebb2a7d00dcb32215d004730a2aff9fde2aa91f83c37eed9d554d5af036"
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
