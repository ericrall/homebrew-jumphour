cask "jump-hour" do
  version "1.2,22"
  sha256 "159f227421eda07a1eb68d4153b23f5230150853ae7d4e07b6238acec9164b76"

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
