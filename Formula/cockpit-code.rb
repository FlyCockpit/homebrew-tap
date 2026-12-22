class CockpitCode < Formula
  desc "Terminal coding agent with TUI, headless mode, and ACP server"
  homepage "https://github.com/FlyCockpit/cockpit-code"
  version "1.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.3/cockpit-code-1.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "b1c035addcdd9cf71ce76313b0b55a0aead4ac864bf73ee91e00888af4c4aeec"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.3/cockpit-code-1.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "1840b3577e58c84d2678b00e7465fafa4ef3e66f9d4d5a45cde37ef42dd0f9d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.3/cockpit-code-1.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22ce0edd33d4a600da648255a28929550307e3a942aa8fd6ba17e8099c26dfc0"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.1.3/cockpit-code-1.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61d6870db042279f246c2646c57413b4e366552635e724c10ab831effb3847f8"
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
