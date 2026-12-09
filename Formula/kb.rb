class Kb < Formula
  desc "Knowledge-base CLI and local MCP server"
  homepage "https://github.com/FlyCockpit/knowledge-base"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.1/kb-aarch64-apple-darwin.tar.xz"
      sha256 "b9b99d6f0a747c4a0493d08671e5f37532bddbc154ce8a27e30eef49ebe94262"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.1/kb-x86_64-apple-darwin.tar.xz"
      sha256 "afb86f9a01d4c9d40a6002f36ec1e8a68ae6139590713524831f5af4435b0503"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.1/kb-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d91d406abab65dafe7db262997c4c60e81b60654b3b38239263504c699103597"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.1/kb-x86_64-unknown-linux-musl.tar.xz"
      sha256 "86a09b97e9dddb65595d136b3c24b992df3d749ea9f4b986e76aee4a366a03b9"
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
