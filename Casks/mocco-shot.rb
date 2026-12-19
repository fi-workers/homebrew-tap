cask "mocco-shot" do
  version "0.1.7"
  sha256 "ce523e37cf7c057d8781b7d9fad114498571974f07cf42ef39548fd4d4cb66e5"

  url "https://api.mocco.club/v1/desktop/artifacts/dc201788-f799-4694-817f-6dda060fd39b/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
