cask "handytab" do
  version "0.1.5"
  sha256 "4f3b3b50d438bcea7e744ff854a6dc357567720858451808bf8acac2f6f3bbf3"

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
