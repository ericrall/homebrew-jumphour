cask "jump-hour" do
  version "1.2,18"
  sha256 "be6687b4f136864715f1fece1bc9223144cd48aba93871c2f8791062e139f2f8"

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
