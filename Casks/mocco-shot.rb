cask "mocco-shot" do
  version "0.4.5"
  sha256 "46fce16618bb7f6473145d0359d99eb69545d065d1d7829228708592025bbf1a"

  url "https://api.mocco.club/v1/desktop/artifacts/e7ca9168-2409-4cfc-86e3-37a2b90027f8/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
