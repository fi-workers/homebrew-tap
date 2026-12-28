cask "mocco-shot" do
  version "0.5.2"
  sha256 "62727dab396d1c96e61cd6ea884a9c6aab4a3bdd139e2ca7968a7f648f448eb7"

  url "https://api.mocco.club/v1/desktop/artifacts/474f4f1d-67e9-496c-aa84-a7c06c9521cb/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
