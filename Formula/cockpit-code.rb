class CockpitCode < Formula
  desc "Terminal coding agent with TUI, headless mode, and ACP server"
  homepage "https://github.com/FlyCockpit/cockpit-code"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.1/cockpit-code-1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "84b4e9969a57f85bed2aaabf74013a1a572bff6536657d448e85b9b42dec0332"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.1/cockpit-code-1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "5a73e15742646684ee1ad400c14ab2520f3b46588a7c245299a8f2603c855820"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.1/cockpit-code-1.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8391f28153460acac471da6d6ce32036e9ae383f3235d25651236de74587584"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.1/cockpit-code-1.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a770623112ec47c9992092a74370dd25abfbb7a044de30b7d37547cfd632730"
    end
  end

  def install
    bin.install "cockpit-code"
    doc.install "THIRD_PARTY_LICENSES.html"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cockpit-code --version")
  end
end
