cask "mocco-shot" do
  version "0.1.6"
  sha256 "23717f33292d68eba2adc71843bb5bcac87b938511374ca615a3c4b26a8649f7"

  url "https://api.mocco.club/v1/desktop/artifacts/1c613aed-a289-48ba-9a77-2a4f797ef669/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
