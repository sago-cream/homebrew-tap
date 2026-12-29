cask "handytab" do
  version "0.1.4"
  sha256 "cc671ebe4330b1410b2fd336d689b47781373571c0b8f0acd3d14da165ea8cba"

  url "https://github.com/sago-cream/handy-tab/releases/download/v#{version}/HandyTab-#{version}.zip"
  name "HandyTab"
  desc "Open a favorite browser tab with a hand wave or trackpad tap"
  homepage "https://github.com/sago-cream/handy-tab"

  depends_on macos: :sonoma

  app "HandyTab.app"

  zap trash: [
    "~/.handytab_config.json",
    "~/Library/LaunchAgents/dev.hsichen.handytab.plist",
    "~/Library/Logs/HandyTab",
  ]
end
