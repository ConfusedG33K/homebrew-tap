cask "shuffle" do
  version "0.5.8"
  sha256 "6c5e4fd95f38efbfe204c00ef9a08c5336e93d3e7eb14bf9fe062d5c9c6496b1"

  url "https://github.com/WizenPainter/shuffle/releases/download/v#{version}/Shuffle-#{version}.dmg"
  name "Shuffle"
  desc "GPU-rendered file manager"
  homepage "https://www.shuffleapp.co/"

  auto_updates true
  depends_on macos: :monterey

  app "Shuffle.app"

  zap trash: [
    "~/Library/Application Support/Shuffle",
    "~/Library/Caches/com.shuffle.app",
    "~/Library/Preferences/com.shuffle.app.plist",
    "~/Library/Saved Application State/com.shuffle.app.savedState",
  ]
end
