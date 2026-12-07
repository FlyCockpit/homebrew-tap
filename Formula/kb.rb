class Kb < Formula
  desc "Knowledge-base CLI and local MCP server"
  homepage "https://github.com/FlyCockpit/knowledge-base"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.0/kb-aarch64-apple-darwin.tar.xz"
      sha256 "a22eca3cdc5f661f6d89e5a27206d32a063ef07ecf073700aa023c739ed5e1c8"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.0/kb-x86_64-apple-darwin.tar.xz"
      sha256 "39ea72bcc57b4156408df681a807355bfc036bba36f23fc427d36bb7beebf61a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.0/kb-aarch64-unknown-linux-musl.tar.xz"
      sha256 "a6bf0ea20af31391265d7a5c72409f5556c65c21c1e643b5eb31bc6392e422bf"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.0/kb-x86_64-unknown-linux-musl.tar.xz"
      sha256 "277854dde57371d2c663c93ef68fc7b016d05de421cbecc85f025de43593b6e7"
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
