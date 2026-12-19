cask "mocco-shot" do
  version "0.1.5"
  sha256 "ce79f8441d45225ca71848dcb11cf5ae3d71052de74a95e8612df051894f64ef"

  url "https://api.mocco.club/v1/desktop/artifacts/71952891-274c-4cf8-9089-2ac5fa5bacec/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
