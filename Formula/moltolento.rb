class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.33"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.33/moltolento_0.1.33_darwin-aarch64.tar.gz"
      sha256 "3f2f2f61580f2b3d42b8ba6deddaefbcb9bf043975d71ec5e2f5bbb6eb10b46e"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.33/moltolento_0.1.33_darwin-x86_64.tar.gz"
      sha256 "fe790d8ae8aa80f44bd2b5ecaa3bfa95ee8a8228f32052b50b379fd4620e8d0b"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.33/moltolento_0.1.33_linux-aarch64.tar.gz"
      sha256 "9ca650837f5148b4a9a5db52fcf311393fde430823e7a31152dd1a8981008913"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.33/moltolento_0.1.33_linux-x86_64.tar.gz"
      sha256 "2cf291904edf639b79f7e583ebe8c36e31833366a4598cc049cb420513ef421a"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
