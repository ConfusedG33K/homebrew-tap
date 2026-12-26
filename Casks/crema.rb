cask "crema" do
  version "2.0.3"
  sha256 "ea379e9cef6f0f9c92028baf4b5527a77efe98a3c2e6aede14fca55d24999c9c"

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
