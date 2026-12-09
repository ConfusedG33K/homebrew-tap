cask "crema" do
  version "2.0.1"
  sha256 "f7555f7f13a8c2f145609e5a3468799815dfca6bdc9859bf43c6541c66dd20de"

  url "https://github.com/colatte/crema/releases/download/v#{version}/Crema-#{version}.dmg"
  name "Crema"
  desc "Now playing, volume, and brightness HUDs for the notch"
  homepage "https://colatte.github.io/crema/"

  auto_updates true
  depends_on macos: :sonoma

  app "Crema.app"

  zap trash: [
    "~/Library/Application Support/Crema",
    "~/Library/Caches/com.colatte.crema",
    "~/Library/HTTPStorages/com.colatte.crema",
    "~/Library/Preferences/com.colatte.crema.plist",
    "~/Library/Saved Application State/com.colatte.crema.savedState",
  ]
end
