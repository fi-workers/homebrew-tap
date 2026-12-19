cask "mocco-shot" do
  version "0.1.4"
  sha256 "dd4978574588257f4de24a55a75fa8ccca8ec3e78d6053dfd93ccc8299f9aa70"

  url "https://api.mocco.club/v1/desktop/artifacts/b6c11c98-0c25-4e97-b436-cfa199e13a49/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
