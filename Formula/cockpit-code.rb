class CockpitCode < Formula
  desc "Terminal coding agent with TUI, headless mode, and ACP server"
  homepage "https://github.com/FlyCockpit/cockpit-code"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.0/cockpit-code-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "074db14c93d62540a567aad1270ac8a4ea52cfff7e45a32dc006ea9bff6e920e"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.0/cockpit-code-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d91b676c8faaa3a930d580c46a0cd3effe34fbe1b3f0b72271874f487df24ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.0/cockpit-code-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d6d43b5b18c37df54a24ece6d0b907943d6b237db775756413fae4b1c1dfe4d"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.0/cockpit-code-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ce7505640fc6373810536221f02fb3669f50eea714be1f1e348ede65ff1844a"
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
