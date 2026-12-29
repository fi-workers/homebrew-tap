class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.34"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.34/moltolento_0.1.34_darwin-aarch64.tar.gz"
      sha256 "b67711c4e35e4aa1d05a213cf47ceebfdc15acd4962465abfd0c66c79ab366ae"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.34/moltolento_0.1.34_darwin-x86_64.tar.gz"
      sha256 "d8eddfe737a11a5d57f95c6d25cb505f4e39b6e637a3ddcc88556a379321b134"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.34/moltolento_0.1.34_linux-aarch64.tar.gz"
      sha256 "6c577d98fbc84bd8c0170320aa27ff9f7296d0272e3d6ace4bca2e7cbf721b22"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.34/moltolento_0.1.34_linux-x86_64.tar.gz"
      sha256 "bfbf089c3237e4033e7ad81b131d33a1176184657d95b0173fbb372a6c5709e7"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
