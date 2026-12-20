cask "mocco-shot" do
  version "0.2.1"
  sha256 "8142636a3917d751e72de9ae21bd56ff181be72359a48f4c6eb1fb728b85397d"

  url "https://api.mocco.club/v1/desktop/artifacts/6915d5d3-038b-4367-8c61-4aa106774d3d/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
