cask "mocco-shot" do
  version "0.4.1"
  sha256 "d3a6936b9f442682c5f950d9793819005e508e3a257042915bde08ba1c07a752"

  url "https://api.mocco.club/v1/desktop/artifacts/66780894-df6b-4159-924e-99eb5d50b8bc/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
