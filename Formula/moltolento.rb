class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.31/moltolento_0.1.31_darwin-aarch64.tar.gz"
      sha256 "ccd2c964494d452cc1f8c746a1a3ef54615f422f7de69b0b9312715b23432c3e"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.31/moltolento_0.1.31_darwin-x86_64.tar.gz"
      sha256 "e4bba360458514960b54611bd50bad73f88769c1bf98b640d9bb1cb924c7d8dc"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.31/moltolento_0.1.31_linux-aarch64.tar.gz"
      sha256 "f7d9f73e9eebd9c12b1bd534e9077882e36f17f2eac059cd170c04a3388d0c6e"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.31/moltolento_0.1.31_linux-x86_64.tar.gz"
      sha256 "1a045e3ccb8585ce41a28893fd1c06d9490a2959c807103c91ab9a801eb30e6e"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
