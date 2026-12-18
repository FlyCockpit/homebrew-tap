class Kb < Formula
  desc "Knowledge-base CLI and local MCP server"
  homepage "https://github.com/FlyCockpit/knowledge-base"
  version "1.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.3/kb-aarch64-apple-darwin.tar.xz"
      sha256 "fbe1761a9f559f3d05cbb8a1fe746cef9eb6b72e64f0e6dc23c40b5a7d3c00ad"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.3/kb-x86_64-apple-darwin.tar.xz"
      sha256 "0ce729d212f3b90ee587e69f62d791a74846f281b39de97c5741340a57b5e73f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.3/kb-aarch64-unknown-linux-musl.tar.xz"
      sha256 "50712505feb2e104a693ea6e8c7e20601013f442ac7cc977d237822822592576"
    end
    on_intel do
      url "https://github.com/FlyCockpit/knowledge-base/releases/download/v1.1.3/kb-x86_64-unknown-linux-musl.tar.xz"
      sha256 "fa8e89dadaea8e37181d19556551af26e6ea0df2877cf3f51f5136e9a3d3b85f"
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
