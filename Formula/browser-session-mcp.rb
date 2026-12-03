class BrowserSessionMcp < Formula
  desc "Isolated, long-lived Chrome sessions for AI agents over MCP"
  homepage "https://github.com/xav-ie/browser-session-mcp"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.1/browser-session-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "71f78c570d69a4671f7e595248bf746b8984a9764a47b612026f92cd902c10c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.1/browser-session-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c61107707740afec84a10ac54f9342621f5f3557acc91c8ce6c98f5b3d7913f"
    end
    on_arm do
      url "https://github.com/xav-ie/browser-session-mcp/releases/download/v0.2.1/browser-session-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91826b0b3691443b2f92186c7c21d7ee79a4a37d0263b8955c20d922d56fa244"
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
