class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.26/moltolento_0.1.26_darwin-aarch64.tar.gz"
      sha256 "4dc80c08a319198ddcbe0784e16196f97b6f34ad90d888719d4e171d49b98251"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.26/moltolento_0.1.26_darwin-x86_64.tar.gz"
      sha256 "0d50adf889555662ef3586fc1589286b434c828c47728f5e0bb530690722b9a3"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.26/moltolento_0.1.26_linux-aarch64.tar.gz"
      sha256 "03a4c96f6bcdf742bc83a1d7c281f38ffe7fc3e1c34b873d6cd7c27aa61fffdc"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.26/moltolento_0.1.26_linux-x86_64.tar.gz"
      sha256 "b74f809bdb2ac609d33cab02badac0093963e00a4ffff98df4407368dc4752bc"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
