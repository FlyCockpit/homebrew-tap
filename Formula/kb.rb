class Kb < Formula
  desc "Knowledge-base CLI and local MCP server"
  homepage "https://github.com/FlyCockpit/knowledge-base"
  version "1.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.2/kb-aarch64-apple-darwin.tar.xz"
      sha256 "92f36bd7d370919ebfed2b7375229b31141ac98ed4609d98e9427633272506b4"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.2/kb-x86_64-apple-darwin.tar.xz"
      sha256 "208b1a78384040c3baa876a1318b3eb1f0bcc128a166ef5874ec8918bd8bf67e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.2/kb-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2bae7bb002aa0a1224618a0b6d7f7f5c6b17d0441a7be520416fb117eda6c4a3"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.2/kb-x86_64-unknown-linux-musl.tar.xz"
      sha256 "a4594b9f92c79133ce52c693a6c5b962ea8936b112a238a8af03f9db3d7ac9d7"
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
