cask "mocco-shot" do
  version "0.5.3"
  sha256 "974652116d88ad41971240109a20c2abdceed8fab6c33e023bfbe0cc08c22b22"

  url "https://api.mocco.club/v1/desktop/artifacts/b93e5582-add6-4e1b-bedb-dea66218de1c/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
