class Skywrite < Formula
  desc "Agent-friendly media understanding, synchronization, and editing CLI"
  homepage "https://github.com/FlyCockpit/skywrite"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.0/skywrite-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e752497345a5933e4240033f68ade379a06e49e9ee10f5e93c5ae8c989b9da1a"
    end
    on_intel do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.0/skywrite-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "039beacc5915c86aec0daf960cc768fe25b2e30fdc2335e9d4f2527ff7f60154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.0/skywrite-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4f65b5a55747b450fde6f70a6d78db5dce656bf81f0652461f76739c0ab261b"
    end
    on_intel do
      url "https://github.com/FlyCockpit/skywrite/releases/download/v1.1.0/skywrite-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0aa045f0bedd4b837f924d5df86a1f789857cb20b441a44914fe4c2ae74db867"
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
