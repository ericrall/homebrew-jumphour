cask "jump-hour" do
  version "1.2,20"
  sha256 "5c6bab9b775e28a1b395fa7935bfbaaf8bb6e2e5c9267895a8245a1ad42c9aa3"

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
