cask "comux" do
  version "0.7.5"
  sha256 "ad30c3dfad1562eb2a8e2a7f1717f78813e5ee5aee01a42172f9941920090b19"

  url "https://github.com/sago-cream/comux/releases/download/v#{version}/comux-#{version}.zip"
  name "comux"
  desc "macOS menu bar app to track and sort Codex account limits"
  homepage "https://github.com/sago-cream/comux"
  auto_updates true
  depends_on macos: :sonoma

  app "comux.app"

  zap trash: [
    "~/.comux",
  ]
end
