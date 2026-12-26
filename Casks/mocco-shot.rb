cask "mocco-shot" do
  version "0.5.0"
  sha256 "fb6fe615114d7a43ffe575dbe5171f9f369e4135c54ab8c76c6eb2862474e4b3"

  url "https://api.mocco.club/v1/desktop/artifacts/c47e74a1-9aab-4d9f-9d56-6456f49aa3b6/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
