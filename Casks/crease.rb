cask "crease" do
  version "1.0.0"
  sha256 "71c229aeb8b54a3954a18ed4e85dce50cfec91f7a91ee16dce57d9216977dd3c"

  url "https://github.com/ConfusedG33K/Crease/releases/download/v#{version}/Crease-#{version}.dmg"
  name "Crease"
  desc "Lightweight macOS menu bar app for live cricket scores"
  homepage "https://github.com/ConfusedG33K/Crease"

  depends_on macos: :sequoia

  app "Crease.app"

  zap trash: [
    "~/Library/Caches/com.crease.menubar",
    "~/Library/Containers/com.crease.menubar",
    "~/Library/HTTPStorages/com.crease.menubar",
    "~/Library/Preferences/com.crease.menubar.plist",
  ]
end
