cask "jump-hour" do
  version "1.2,21"
  sha256 "c2c88cec3c4082381f29b7f8a1b497a40bcb4684cf40934be455097578c0d0ac"

  url "https://rall.digital/downloads/jump-hour-#{version.csv.first}.#{version.csv.second}.zip"
  name "jump hour"
  desc "Orbital jump-hour menu-bar clock and desktop widgets"
  homepage "https://rall.digital/clock/"

  livecheck do
    url "https://rall.digital/downloads/jump-hour-appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "jump hour.app"

  zap trash: [
    "~/Library/Preferences/com.theralls.hourring.plist",
    "~/Library/Caches/com.theralls.hourring",
  ]
end
