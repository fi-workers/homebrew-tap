cask "mocco-shot" do
  version "0.4.0"
  sha256 "d12b70200107ba6fccbf27af3defd526542b7f466db1a4f15028c9b481d4f053"

  url "https://api.mocco.club/v1/desktop/artifacts/305e17c2-6c18-4934-8dc1-72698e6a2889/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
