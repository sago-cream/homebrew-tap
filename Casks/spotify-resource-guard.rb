cask "spotify-resource-guard" do
  version "1.0.0"
  sha256 "3b0b0da26dbd74f71d767c0f02fb57a7670d9d531d62a0ccbe1ac824822dd8f2"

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
