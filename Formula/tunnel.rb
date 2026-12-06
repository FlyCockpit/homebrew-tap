class Tunnel < Formula
  desc "Share local ports at preview URLs over one outbound connection"
  homepage "https://github.com/FlyCockpit/tunnel"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.2.0/tunnel-aarch64-apple-darwin.tar.xz"
      sha256 "9c543c4657b18e83213859b89ba09d75c35002aac5f8251f248d07d92ee4ae2d"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.2.0/tunnel-x86_64-apple-darwin.tar.xz"
      sha256 "c0cb3dab45d377f207b23b93de67089ada781441c83e3d4ea87187f978250bbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.2.0/tunnel-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ee762181302844020a82a0638dcabd3f9e483a3b2d2a7b2e0054cfe584095be2"
    end
    on_intel do
      url "https://github.com/FlyCockpit/tunnel/releases/download/v1.2.0/tunnel-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d527ca953e4bea8d921cd06a805dda493264ef5e3eb6a38623a801d7e06c4992"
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
