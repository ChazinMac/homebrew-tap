cask "tellie" do
  version "1.8"
  sha256 "43e54d051778e4995081a5d9c4160dc70038280f82c049f867b147f13ab29885"

  url "https://tellieapp.com/Tellie-#{version}.dmg"
  name "Tellie"
  desc "Voice-following teleprompter in the notch"
  homepage "https://tellieapp.com/?via=mkt-brew"

  livecheck do
    url "https://tellieapp.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tellie.app"

  zap trash: [
    "~/Library/Application Support/Tellie",
    "~/Library/Caches/io.skytech.Tellie",
    "~/Library/HTTPStorages/io.skytech.Tellie",
    "~/Library/Preferences/io.skytech.Tellie.plist",
    "~/Library/WebKit/io.skytech.Tellie",
  ]
end
