class Kb < Formula
  desc "Knowledge-base CLI and local MCP server"
  homepage "https://github.com/FlyCockpit/knowledge-base"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.2.0/kb-aarch64-apple-darwin.tar.xz"
      sha256 "090d3d50050bf01ec8d99bb9a3f9ddcbd30e522f4f2974cd51da91c1f3554b65"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.2.0/kb-x86_64-apple-darwin.tar.xz"
      sha256 "885c6f49bbb3d55a9108e7adc0b0b0bf3e013b2ba4992709aa3ce1b78c1d463d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.2.0/kb-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f1631c676f23645c520eac0f6d9fd080b6a02893469310f1d93461a313ef386b"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.2.0/kb-x86_64-unknown-linux-musl.tar.xz"
      sha256 "11e4539dd14e619608662f6a0041719620240eebc06c03a625777a8f7ccfbd24"
    end
  end

  def install
    bin.install "kb"
  end

  def caveats
    <<~EOS
      Sign this machine in to your knowledge-base server (you approve it in the browser):
        kb login --server https://<your kb server>
      Your server's Settings -> MCP access also shows an installer for the
      kb release that matches that server.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kb --version")
  end
end
