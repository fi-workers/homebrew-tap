class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.20/moltolento_0.1.20_darwin-aarch64.tar.gz"
      sha256 "0b93a14930a460f7a427eb8514c28989327d688a5000bc50053bba8e38725f3e"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.20/moltolento_0.1.20_darwin-x86_64.tar.gz"
      sha256 "edc5ed3cce135a5fbddfe75bc5ef9d9508331ded75aaa0b61f8d13ee62d682d9"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.20/moltolento_0.1.20_linux-aarch64.tar.gz"
      sha256 "c87663e7d44d7a1204d371c54dcb5d9d537796399988a718f52155a56d428b8f"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.20/moltolento_0.1.20_linux-x86_64.tar.gz"
      sha256 "cf104a2d733ba9ffbd170a95466510cb52f5ed7a1204fb358c776b1b68d3fc34"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
