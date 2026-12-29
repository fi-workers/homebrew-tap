class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.35"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.35/moltolento_0.1.35_darwin-aarch64.tar.gz"
      sha256 "096e110628ccd1a6766596ab79f826eea91c7c11ed983504933d6eddb11440fa"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.35/moltolento_0.1.35_darwin-x86_64.tar.gz"
      sha256 "78b7507dd8f7a918a370d6b2d808d2c84e6b0c87056249ea7a24f0583957bc0d"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.35/moltolento_0.1.35_linux-aarch64.tar.gz"
      sha256 "2edcbcd280f1169d6fcd889ab6266f93db3a1d3d1b36e9269390c316c2eefed2"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.35/moltolento_0.1.35_linux-x86_64.tar.gz"
      sha256 "8653f9bdb98bae7d5ea22ac5bc3658dcf68addd2e22afe08f8f607dacbd7bade"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
