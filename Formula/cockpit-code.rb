class CockpitCode < Formula
  desc "Terminal coding agent with TUI, headless mode, and ACP server"
  homepage "https://github.com/FlyCockpit/cockpit-code"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.2.0/cockpit-code-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "26ddc2c7846c761017a7daaebcc375a4759c3263529b8d1a3cfe5c786c268b4c"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.2.0/cockpit-code-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2720894e328c98180b4493ed3758466270f3907a110662da6f88bb92a8f43b11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.2.0/cockpit-code-1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e11da9d5427d9004a036e53684089a64a3f8d62bf96238d3c8b342444ea0f03"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.2.0/cockpit-code-1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1ad8131ca3292ffd6e5be49e9eda815d283c99d10f19699bbf725794c0092fd"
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
