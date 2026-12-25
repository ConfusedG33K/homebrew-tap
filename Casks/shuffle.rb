cask "shuffle" do
  version "0.6.0"
  sha256 "4afe2bfe8993b4f4fb4ab8e7c47ed37957bd3015a1eeb865239343abb30b7d08"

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
