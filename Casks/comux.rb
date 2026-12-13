cask "comux" do
  version "0.7.4"
  sha256 "6e4509dcbe395af88c9d786464a077a2745695280b26d8a79bafbe08b6e4cb6b"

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
