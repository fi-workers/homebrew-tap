cask "mocco-shot" do
  version "0.4.3"
  sha256 "3c8879c474229d3c27232b1fc103de62a3fc16b5202cbdb071825bcaa47cdffd"

  url "https://api.mocco.club/v1/desktop/artifacts/66a2ce5e-14b7-4d2c-aade-a42ed58f8612/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
