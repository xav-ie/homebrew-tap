class BrowserSessionMcp < Formula
  desc "Isolated, long-lived Chrome sessions for AI agents over MCP"
  homepage "https://github.com/xav-ie/browser-session-mcp"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.0/browser-session-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "234fb464576fc3388a9bf7659b61d2aec84e2d14e129f2c3e1fed404be12b7e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.0/browser-session-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6b5de69cfd460b2e15bfa111b6b2d5d917e6fc8fbbbdd96ad062dfd3c814074"
    end
    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.0/browser-session-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01c33640ae32aa4f517fb2c8989206d4226db86382a7a0992019ebb4d57e523d"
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
