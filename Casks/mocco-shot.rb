cask "mocco-shot" do
  version "0.1.0"
  sha256 "519dcf234e486b2377c5f3551c8232815134a8743c8cf2584efca38588bb2a5f"

  url "https://api.mocco.club/v1/desktop/artifacts/7d0e008c-3d19-457d-bae8-306200437197/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
