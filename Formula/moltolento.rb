class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.28/moltolento_0.1.28_darwin-aarch64.tar.gz"
      sha256 "60934d31c00109f1f5f7d2bf28eb0cbfbc3882a4412bf8d65505c00502554aa4"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.28/moltolento_0.1.28_darwin-x86_64.tar.gz"
      sha256 "cf5c594eb41262664cc453af71c9beedc1f7dab983d22091e58f1231adbc1669"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.28/moltolento_0.1.28_linux-aarch64.tar.gz"
      sha256 "ed9cdf34f2e74ee0436e593a777de2fd6a2fcec47e76652d0c4a2695672f7f1c"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.28/moltolento_0.1.28_linux-x86_64.tar.gz"
      sha256 "eff2ab50d75f33b6220a9c851679e8f8ed29c3f61264f06b27aa9c154d6c2178"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
