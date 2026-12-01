class Tunnel < Formula
  desc "Share local ports at preview URLs over one outbound connection"
  homepage "https://github.com/FlyCockpit/tunnel"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.0.0/tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "fad1fe0135b26145b5ae9b96c71d495b37240f2cc5be5ec19c9b62c35de19690"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.0.0/tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "58686a913d8a4a699dbb082e58ce601fa24aa9c83780a0529f7fd2c1254201e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.0.0/tunnel-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d7ec30cdae38c94fe1871cc536c4ca700dac7ca210721ae3fdeac60427211328"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.0.0/tunnel-x86_64-unknown-linux-musl.tar.xz"
      sha256 "c6a956958fffb0fb65ce0e596b2135a24ef8033c170c4b1618d1964775a2947d"
    end
  end

  def install
    bin.install "tunnel"
  end

  def caveats
    <<~EOS
      Sign this machine in to your server (you approve it in the browser):
        tunnel login https://<your tunnel server>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tunnel --version")
  end
end
