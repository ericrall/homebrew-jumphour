cask "jump-hour" do
  version "1.2,19"
  sha256 "96afe932fb4a5fb6d4897fbf4d29610052471c02586728354ffee239dda09993"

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
