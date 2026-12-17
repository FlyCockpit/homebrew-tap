class Skywrite < Formula
  desc "Agent-friendly media understanding, synchronization, and editing CLI"
  homepage "https://github.com/FlyCockpit/skywrite"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.1/skywrite-1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "51d32ffcc722f3ec4af96a80e4d10ebe0d15eb23c39abcc6aef566a6eecfcb60"
    end
    on_intel do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.1/skywrite-1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "85abc7a1adac0c14d0324bce2ee2b39ded46230748d05a026f70dc3b70e685dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.1/skywrite-1.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a1d0de7c778899741ee7a38a981663d9a6184a78953cd4a98e7d0aa72bae19f8"
    end
    on_intel do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.1/skywrite-1.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d1c587504f4c1ccae2627c2b9758d8c33c3666edf7b221fa42bdc0fbf3e6e8b"
    end
  end

  depends_on "ffmpeg"

  def install
    bin.install "skywrite"
    doc.install "THIRD_PARTY_LICENSES.html",
                "fonts-OFL.txt",
                "transcribe-cpp-THIRD-PARTY-LICENSES.md"
    doc.install "musl-COPYRIGHT.txt" if File.exist?("musl-COPYRIGHT.txt")
  end

  def caveats
    <<~EOS
      Verify your FFmpeg setup with:
        skywrite doctor

      Homebrew's ffmpeg formula omits libass (burned-in captions) and
      rubberband (pitch-preserving speed changes). For those features,
      install ffmpeg-full and put it first on your PATH:
        brew install ffmpeg-full
        export PATH="$(brew --prefix ffmpeg-full)/bin:$PATH"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skywrite --version")
  end
end
