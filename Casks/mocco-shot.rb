cask "mocco-shot" do
  version "0.5.1"
  sha256 "248e20b282ba900232c88478bf0352051abefbc8b27fa5d30c3f5f3e277f3f89"

  url "https://api.mocco.club/v1/desktop/artifacts/9e1b7d02-7016-4b6d-ac7e-9264d7049ff2/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
