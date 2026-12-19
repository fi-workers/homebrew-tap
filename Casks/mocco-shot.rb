cask "mocco-shot" do
  version "0.1.1"
  sha256 "fa7107ec0c26a9cb65dbe377ad22c6290c71c92c76bb7a6311837cadabdef945"

  url "https://api.mocco.club/v1/desktop/artifacts/62065750-9eba-4154-ab91-fda188c2aa93/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
