cask "metadata" do
  version "1.8.0"
  sha256 "601b742e7f7c4ea4bf83916121c198182f3a7b40056720511dd96ce56f40da0e"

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
