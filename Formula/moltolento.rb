class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.30/moltolento_0.1.30_darwin-aarch64.tar.gz"
      sha256 "f8d93114e7496c745f51656eeaf53a13714eaa16911a704a2ab46360caf48e25"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.30/moltolento_0.1.30_darwin-x86_64.tar.gz"
      sha256 "f8daf32e445c87412da1f9976b53beb72ccb65b5936e9e78f9ad86c50dd7a57e"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.30/moltolento_0.1.30_linux-aarch64.tar.gz"
      sha256 "e1f1efabf8a6fc2d1616c6e79ca948118b684554b6da6d3e28b7859d0c1bb4c9"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.30/moltolento_0.1.30_linux-x86_64.tar.gz"
      sha256 "8d5620f3af53ccbd401a5a3189710c2342a37e80543a31131160fd29d7a025e9"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
