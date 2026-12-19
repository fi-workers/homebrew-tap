cask "mocco-shot" do
  version "0.1.2"
  sha256 "b7257291343f382dc8f57ae400330316c55bd33e556d6b8018f8092a67057361"

  url "https://api.mocco.club/v1/desktop/artifacts/4a2cb435-fc48-4e0d-8531-168e58d1b882/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
