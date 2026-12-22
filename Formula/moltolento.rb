class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.27/moltolento_0.1.27_darwin-aarch64.tar.gz"
      sha256 "35080c217155eeb57c1ee6b8c3165c6caaa600cfc35e487c0d25b225d11696c1"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.27/moltolento_0.1.27_darwin-x86_64.tar.gz"
      sha256 "23546bf047de369d11aded9c384461b3582b7db0ba69a566020829dd3b3bd483"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.27/moltolento_0.1.27_linux-aarch64.tar.gz"
      sha256 "b4bc3e35f3911652ce3d447802abe4435343ab9f32a26c7cda2287c684d4f785"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.27/moltolento_0.1.27_linux-x86_64.tar.gz"
      sha256 "e0f57cd1c5a69f90a7629dbb36e3312534797041b1d4cfde358f83f65a9ae282"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
