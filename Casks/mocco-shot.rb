cask "mocco-shot" do
  version "0.1.3"
  sha256 "fe129001312b83ef8d45e3dde9e28e6db3cce7e891a0f0ae63ddc00e8ee19e80"

  url "https://api.mocco.club/v1/desktop/artifacts/eac10324-39e6-4249-9543-de157dbf634d/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
