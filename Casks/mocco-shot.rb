cask "mocco-shot" do
  version "0.4.4"
  sha256 "b6d18fa27dd2c3c2f0b18872de79989f04ff476df9f52eef3042d04b4c1603ff"

  url "https://api.mocco.club/v1/desktop/artifacts/5f9d89e1-42ae-4508-8ffd-512f904621a3/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
