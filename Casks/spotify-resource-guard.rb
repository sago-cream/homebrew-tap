cask "spotify-resource-guard" do
  version "1.1.0"
  sha256 "3f579f78f6552ab82e509c29d39089819062679cb28416b989ccf0d215775550"

  url "https://github.com/sago-cream/spotify-resource-guard/releases/download/v#{version}/SpotifyResourceGuard-#{version}.dmg"
  name "Spotify Resource Guard"
  desc "Menu bar utility that quits paused Spotify after sustained high CPU usage"
  homepage "https://github.com/sago-cream/spotify-resource-guard"

  depends_on macos: :ventura

  app "Spotify Resource Guard.app"

  uninstall quit:       "dev.hsichen.SpotifyResourceGuard",
            login_item: "Spotify Resource Guard"

  zap trash: [
    "~/Library/Application Support/Spotify Resource Guard",
    "~/Library/Logs/Spotify Resource Guard",
    "~/Library/Preferences/dev.hsichen.SpotifyResourceGuard.plist",
  ]
end
