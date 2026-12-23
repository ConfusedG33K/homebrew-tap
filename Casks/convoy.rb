cask "convoy" do
  version "2.1.0"
  sha256 "1850e1d955c1817df1eec4367c04aa21f9a55955e3a615360db13ef588e8fff1"

  url "https://github.com/TheDynamicPunk/Convoy/releases/download/v#{version}/Convoy-#{version}.dmg"
  name "Convoy"
  desc "Native download manager"
  homepage "https://thedynamicpunk.github.io/"

  depends_on macos: :sonoma

  app "Convoy.app"

  zap trash: [
    "~/Library/Application Support/Convoy",
    "~/Library/Caches/io.github.thedynamicpunk.convoy",
    "~/Library/HTTPStorages/io.github.thedynamicpunk.convoy",
    "~/Library/Preferences/io.github.thedynamicpunk.convoy.plist",
  ]
end
