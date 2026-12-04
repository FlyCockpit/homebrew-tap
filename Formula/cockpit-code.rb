class CockpitCode < Formula
  desc "Terminal coding agent with TUI, headless mode, and ACP server"
  homepage "https://github.com/FlyCockpit/cockpit-code"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.0.0/cockpit-code-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "456493390157b1eec9421096fda8ec488cbc34cdf286c6a4c637239808719a2c"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.0.0/cockpit-code-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8374c805db1e20490fb8d20f0ffdad80945ef4c15c14c0aba3e7b7934e574f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.0.0/cockpit-code-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe5dc1c5bd340afc3df2450547cb248361b9c15a297983aa820122dd175b7379"
    end
    on_intel do
      url "https://github.com/FlyCockpit/cockpit-code/releases/download/v1.0.0/cockpit-code-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "58430f5aaf160c4edcbf96972a68f70dc659b1c243c60db498debf64caf368d1"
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
