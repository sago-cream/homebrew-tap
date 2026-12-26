cask "handytab" do
  version "0.1.3"
  sha256 "73854ef798ce2bae2f3d60714bf512ac89e7ff360c0d90286bb20a6458fef6f1"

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
