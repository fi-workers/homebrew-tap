cask "mocco-shot" do
  version "0.4.2"
  sha256 "25c95d227072fcb131063d85d821512bfcc610baf9423cadd867a102a15ba513"

  url "https://api.mocco.club/v1/desktop/artifacts/d821915e-a1fe-4521-8247-3b9a27046636/download"
  name "Mocco Shot"
  desc "Menu bar capture, recording, and annotation"
  homepage "https://www.mocco.club/shot/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Mocco Shot.app"
end
