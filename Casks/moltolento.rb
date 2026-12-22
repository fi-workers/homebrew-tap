cask "moltolento" do
  version "0.1.26,5e2ba083-fdf1-4a28-83da-9fd3fe8c93b2"
  sha256 "049d51253acf338477388dc304ab1d497001dd7becb3e619e38b92d305651197"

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
