class Kb < Formula
  desc "Knowledge-base CLI and local MCP server"
  homepage "https://github.com/FlyCockpit/knowledge-base"
  version "1.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.4/kb-aarch64-apple-darwin.tar.xz"
      sha256 "5c4c0f79f6a4710db34b3c38eed759194878d1eb6a4d8d713c52853950fa6fa7"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.4/kb-x86_64-apple-darwin.tar.xz"
      sha256 "063f55c118c9ddb5f19ead0d1f42c5c050b7dd238bc6b0a2bfb60a475d822fa2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.4/kb-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ef314d8d42ca479f69cb9e9913fcfe63e36c2ca7db1d8ce6505f38c589e0aadc"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.4/kb-x86_64-unknown-linux-musl.tar.xz"
      sha256 "f26e86e7987ac12377b72c67a53ab7107c3cbbae12a108eacfea0a1ca5eca158"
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
