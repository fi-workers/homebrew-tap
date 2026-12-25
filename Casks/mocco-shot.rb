cask "mocco-shot" do
  version "0.4.7"
  sha256 "94ec6e349c2275733a513573086e55cca5c1316127180767d9a8b105fe98cbcd"

  url "https://api.mocco.club/v1/desktop/artifacts/c554249d-190c-444b-b9f1-446704b4cca6/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
