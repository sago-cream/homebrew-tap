cask "sago-drop" do
  version "0.12.1"
  sha256 "a7f67df7433fda5aa181a945556a95e29b5fceae988b6b969ee394446ede08d4"

  url "https://github.com/sago-cream/sago-drop/releases/download/v#{version}/Sago-Drop-#{version}.zip"
  name "Sago Drop"
  desc "Upload files from the menu bar"
  homepage "https://github.com/sago-cream/sago-drop"

  auto_updates true
  depends_on macos: :sonoma

  app "Sago Drop.app"
end
