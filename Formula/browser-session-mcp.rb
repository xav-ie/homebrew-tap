class BrowserSessionMcp < Formula
  desc "Isolated, long-lived Chrome sessions for AI agents over MCP"
  homepage "https://github.com/xav-ie/browser-session-mcp"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.3/browser-session-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "7be376ffeff63607117991cd36c0b0fc4c5fb7f88f5906c3f731b69de6403d3b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.3/browser-session-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "743f3f7b04162f81ffa8b2b910a4a1b135e056fbc33a5e8a8d880315a4276ca5"
    end
    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.3/browser-session-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64ea39cd5d01363a6b9eacf4ae99790dd00175acec6e82100e08e81d9f00568d"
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
