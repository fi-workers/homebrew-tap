class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.32"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.32/moltolento_0.1.32_darwin-aarch64.tar.gz"
      sha256 "e436954372047fcc33fe3ead0832ed7e4d1985b3e14f8da4a74af56b994946b7"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.32/moltolento_0.1.32_darwin-x86_64.tar.gz"
      sha256 "46c9a3859f342e660845f856d88fcdc4d26743a2ad4e6a10795354e8dee79513"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.32/moltolento_0.1.32_linux-aarch64.tar.gz"
      sha256 "a202dbd9c31781e1da1797a157efe7b42232964686d76f2d0f2029078b4ee79a"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.32/moltolento_0.1.32_linux-x86_64.tar.gz"
      sha256 "be05436376c2a609d40b55b70bf8f6b61e35cca2725e472ff57e207a779a8833"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
