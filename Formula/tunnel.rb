class Tunnel < Formula
  desc "Share local ports at preview URLs over one outbound connection"
  homepage "https://github.com/FlyCockpit/tunnel"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.3.0/tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "e77775a7e1837617f5e94472659530f912aaa44eb0a1f364eff1d4b6b3d70e9e"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.3.0/tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "fa9d6e6f17918762280c470912987a269a5153d7d811145d28c56b385ee8480b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.3.0/tunnel-aarch64-unknown-linux-musl.tar.xz"
      sha256 "44a89fba814b3e3293b29c2728eb6a88057b775db4031fd3faa11ac7c655eedf"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.3.0/tunnel-x86_64-unknown-linux-musl.tar.xz"
      sha256 "10fd5c8b69e2c1afc005a227d011139a30006b60599ec59bdc16d8ea58adcc74"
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
