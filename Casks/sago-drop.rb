cask "sago-drop" do
  version "0.12.0"
  sha256 "4ac105fd5f409efbdcd9ccc5e21a0d820c2b1038aad7fa190567405399645af4"

  url "https://github.com/sago-cream/sago-drop/releases/download/v#{version}/Sago-Drop-#{version}.zip"
  name "Sago Drop"
  desc "Upload files from the menu bar"
  homepage "https://github.com/sago-cream/sago-drop"

  auto_updates true
  depends_on macos: :sonoma

  app "Sago Drop.app"
end
