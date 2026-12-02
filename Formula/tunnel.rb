class Tunnel < Formula
  desc "Share local ports at preview URLs over one outbound connection"
  homepage "https://github.com/FlyCockpit/tunnel"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.1.0/tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "0ee257f09170744da2095cafadfd912da05542399a5c331631f567688c13b88b"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.1.0/tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "7d5b2981baa38fd0757b09b864ef8a30a2c626e5a90907e1cf6cd34287700dca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.1.0/tunnel-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7e57c984e49645f22e8d265067e4df8645ca2938d33dcfa9d62af8fd4f0cd49f"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.1.0/tunnel-x86_64-unknown-linux-musl.tar.xz"
      sha256 "f359a59321dd708f2dc0c8c057a4ad5b1c2de4e3fbc68ce1917e3b5a43e166f6"
    end
  end

  def install
    bin.install "tunnel"
  end

  service do
    name macos: "homebrew.mxcl.tunnel", linux: "homebrew.tunnel" # what the client looks for
    run [opt_bin/"tunnel", "service", "run"]
    keep_alive successful_exit: false
    environment_variables TUNNEL_SERVICE_FATAL_OK: "1"
    log_path var/"log/tunnel.log"
    error_log_path var/"log/tunnel.err.log"
  end

  def caveats
    <<~EOS
      Sign this machine in to your server (you approve it in the browser):
        tunnel login https://<your tunnel server>
      For automatic share restoration, choose tunnel service install or brew services start tunnel; use only one.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tunnel --version")
  end
end
