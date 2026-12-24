cask "mocco-shot" do
  version "0.4.6"
  sha256 "22c58d1a1a319719130c9eec4285fdc5a4e1c4986f92f6134f501b8881596695"

  url "https://api.mocco.club/v1/desktop/artifacts/254f550e-4f85-4bb2-aba6-660ebd798acc/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
