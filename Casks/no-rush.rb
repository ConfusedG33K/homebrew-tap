cask "no-rush" do
  version "0.16.2"
  sha256 "ad77bdd2f24d85a381401b31bc5d7cf6eb3eba9f395e419ba3a2f241b5031119"

  url "https://github.com/amone-labs/no-rush/releases/download/v#{version}/no-rush_universal.dmg"
  name "No Rush"
  desc "Menubar app that plays pure nature soundscapes for focus, rest, and sleep"
  homepage "https://no-rush.app/"

  depends_on :macos

  app "No Rush.app"

  zap trash: [
    "~/Library/Application Support/com.norush.desktop",
    "~/Library/Caches/com.norush.desktop",
    "~/Library/Preferences/com.norush.desktop.plist",
    "~/Library/Saved Application State/com.norush.desktop.savedState",
    "~/Library/WebKit/com.norush.desktop",
  ]
end
