class Moltolento < Formula
  desc "Headless music library CLI, OpenSubsonic/MCP server, and local speaker player"
  homepage "https://moltolento.com/cli"
  version "0.1.36"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.36/moltolento_0.1.36_darwin-aarch64.tar.gz"
      sha256 "cd428dcd6a639e4ce61217a071420e490cf3f828d100f13f53fca433fea845f8"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.36/moltolento_0.1.36_darwin-x86_64.tar.gz"
      sha256 "e0ec6a7140d965609bf50c3288c2a5e21f0dc898f8bd12955c7fd863c94350e4"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.36/moltolento_0.1.36_linux-aarch64.tar.gz"
      sha256 "9f21e876738e1eb8190383726c1d52b8e0e941ba09038bf39c1d83551a795983"
    end
    on_intel do
      url "https://github.com/fi-workers/homebrew-tap/releases/download/cli-v0.1.36/moltolento_0.1.36_linux-x86_64.tar.gz"
      sha256 "4200a2a9cae0623979ff5356d416ae473aee912ff6b1c5d049220724cbbe9b48"
    end
  end

  def install
    bin.install "moltolento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moltolento --version")
  end
end
