cask "mocco-shot" do
  version "0.4.8"
  sha256 "52d26d88624289a175d1c69a9305df117c08f33250b0da8acb5d10d18afea12c"

  url "https://api.mocco.club/v1/desktop/artifacts/32a69503-d6f5-40c2-a2e5-111a624bbc50/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
