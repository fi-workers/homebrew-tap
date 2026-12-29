cask "mocco-shot" do
  version "0.5.4"
  sha256 "e0c6aa430afa93c77f2639ddefa95d3426953388253597fd1298294788e849ab"

  url "https://api.mocco.club/v1/desktop/artifacts/78dfa31c-2864-46b6-a768-e347040f6379/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
