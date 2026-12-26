cask "moltolento" do
  version "0.1.33,33053b76-5fde-4ca4-9655-1e34566fa836"
  sha256 "5c910ba73b77fbca2e523834c01fe8993569857820e816438a2c8dd0c1ecbdb5"

  url "https://api.mocco.club/v1/desktop/artifacts/#{version.csv.second}/download"
  name "Moltolento"
  desc "Native music player for local folders and music servers"
  homepage "https://moltolento.com/"

  livecheck do
    url "https://api.mocco.club/v1/desktop/apps/5e34eac7-27b3-49ba-9dde-66ed1c45f9ff/releases?channel=stable&limit=20"
    strategy :json do |json|
      json["releases"]&.filter_map do |release|
        version = release["version"]
        artifact = release["artifacts"]&.find do |a|
          a["platform"] == "darwin-aarch64" && a["kind"] == "installer" && !a["removed"]
        end
        id = artifact&.dig("url")&.[](%r{/artifacts/([0-9a-f-]+)/download$}, 1)
        next if version.blank? || id.blank?

        "#{version},#{id}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Moltolento.app"

  uninstall launchctl: "app.moltolento.media-helper",
            quit:      "app.moltolento"

  zap trash: [
    "~/Library/Application Support/Moltolento",
    "~/Library/Caches/app.moltolento",
    "~/Library/Logs/Moltolento",
    "~/Library/Preferences/app.moltolento.plist",
    "~/Library/Saved Application State/app.moltolento.savedState",
  ]
end
