cask "goose" do
  version "0.1.0"
  sha256 "b571c72543c298f8aaa4fdb0cb5f712269aa7e211cfa022d8eecd0ea10abeebb"

  url "https://github.com/sago-cream/goose/releases/download/v#{version}/Goose-#{version}.zip"
  name "Goose Overlay"
  desc "Pixel art desktop goose with water and posture reminders"
  homepage "https://github.com/sago-cream/goose"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Goose Overlay.app"

  uninstall quit:  "com.hsi.goose",
            trash: "~/Library/LaunchAgents/Goose Overlay.plist"

  zap trash: [
    "~/Library/Application Support/com.hsi.goose",
    "~/Library/Caches/com.hsi.goose",
    "~/Library/Preferences/com.hsi.goose.plist",
    "~/Library/Saved Application State/com.hsi.goose.savedState",
    "~/Library/WebKit/com.hsi.goose",
  ]
end
