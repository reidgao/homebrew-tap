cask "metadata" do
  version "1.2"
  sha256 "78074ab5bb45f0a0cdaceb69408b47d97a8a8ce66daf5e999e7208ecbc996b85"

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

  depends_on macos: ">= :sequoia"

  app "Metadata.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Metadata.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Metadata",
    "~/Library/Caches/dev.reidgao.Metadata",
    "~/Library/Preferences/dev.reidgao.Metadata.plist",
    "~/Library/Saved Application State/dev.reidgao.Metadata.savedState",
  ]
end
