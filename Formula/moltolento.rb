class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.29/moltolento_0.1.29_darwin-aarch64.tar.gz"
      sha256 "55e72a6a4bd3eb319917801343c278652aded47d0c592c3cf4748ef9e3b09c8f"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.29/moltolento_0.1.29_darwin-x86_64.tar.gz"
      sha256 "d1e1af743f6302a59dcc28a2864f4be17e8aad13467986c788da0943b3215f14"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.29/moltolento_0.1.29_linux-aarch64.tar.gz"
      sha256 "dada98280cd565ac3dfe29df7a52a3d2dab3bc8d6ba5cf021776cb27287a239a"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.29/moltolento_0.1.29_linux-x86_64.tar.gz"
      sha256 "7c1a9bdfeea5c5d9c99ddfd0e23325d095ee3182ea12c5ddf109777a5b9b3022"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
