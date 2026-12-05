class Skywrite < Formula
  desc "Agent-friendly media understanding, synchronization, and editing CLI"
  homepage "https://github.com/FlyCockpit/skywrite"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.0.0/skywrite-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "6840a93e06b9c7ce055c38410b5f8d10389f12cb93758a2ac3a1ea10802403a3"
    end
    on_intel do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.0.0/skywrite-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "e79fcc5b01ce7f689c4ea6c25a84527e8dbb3f4ea20fde073fe58bb6e076f1dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.0.0/skywrite-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "694458999cd446625ef719512918701bca5612f29af9ba40703a8913caeece5c"
    end
    on_intel do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.0.0/skywrite-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "303db2b8827bb36cb740c63118870724e83f235d40aa6d32856c70134514103f"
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
