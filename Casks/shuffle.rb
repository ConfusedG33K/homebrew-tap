cask "shuffle" do
  version "0.5.6"
  sha256 "7b73bfa9b07f1dac103d065ae559ae0fee1abf3f6d4d34111f8732c2fb2b0e84"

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
