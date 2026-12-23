cask "metadata" do
  version "1.8.4"
  sha256 "788d52751e6cdd49c6a873b6cc3fac020eef8ecc91a845be18356c19b35d22fb"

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
