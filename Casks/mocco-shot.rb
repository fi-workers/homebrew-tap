cask "mocco-shot" do
  version "0.2.0"
  sha256 "00545e457a3214f45fea8fb575af87628b90823f60f9ea2a1833992c9a75c3be"

  url "https://api.mocco.club/v1/desktop/artifacts/7029355b-f83d-46f9-915f-3ce0eca5596b/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
