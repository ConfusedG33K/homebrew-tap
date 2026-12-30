cask "shuffle" do
  version "0.6.1"
  sha256 "33a434519f039a41963ce2748f8514a1688fda9b03c1e95137333437ed07d0d8"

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
