cask "metadata" do
  version "1.3.1"
  sha256 "c458ec06bd994c104d02b3431e3dfad70d4e0a570efd9bc5f208df65f1e0b892"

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

  zap trash: [
    "~/Library/Application Support/Metadata",
    "~/Library/Caches/dev.reidgao.Metadata",
    "~/Library/Preferences/dev.reidgao.Metadata.plist",
    "~/Library/Saved Application State/dev.reidgao.Metadata.savedState",
  ]
end
