cask "metadata" do
  version "1.8.5"
  sha256 "8204bb4dbc3fb5ef37129ec5a42d26e9a400eb71d63760f5c98faceb9e691590"

  url "https://meta.reidgao.com/releases/Metadata-#{version}.dmg"
  name "Metadata"
  desc "View, edit, batch remove, and template file metadata locally on Mac"
  homepage "https://meta.reidgao.com/"

  livecheck do
    url "https://meta.reidgao.com/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sequoia

  app "Metadata.app"
  binary "#{appdir}/Metadata.app/Contents/Helpers/metadata"

  zap trash: [
    "~/Library/Application Support/Metadata",
    "~/Library/Caches/dev.reidgao.Metadata",
    "~/Library/Preferences/dev.reidgao.Metadata.plist",
    "~/Library/Saved Application State/dev.reidgao.Metadata.savedState",
  ]
end
