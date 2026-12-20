cask "mocco-shot" do
  version "0.3.0"
  sha256 "ca2a48be317396b2336e54c69b661aa33976446d9e52b19e0e939daf0da5ba7a"

  url "https://api.mocco.club/v1/desktop/artifacts/5cc8b5c8-f244-4120-99ca-693fe5a0a201/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
