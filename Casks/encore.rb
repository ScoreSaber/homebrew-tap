cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.15"
  sha256 arm:   "c9e02d5d45616cae54130a4cfa05b2a49d1b60ff76ef52230e217d367d36ec88",
         intel: "a536bc4751dda66966cac5b895a58bf3dc3780f72461b410919c529a2aa5db5a"

  url "https://github.com/ScoreSaber/encore/releases/download/v#{version}/Encore-#{version}-macos-#{arch}.dmg"
  name "Encore"
  desc "Desktop companion for Beat Saber"
  homepage "https://encore.scoresaber.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Encore.app"

  zap trash: [
    "~/Library/Application Support/Encore",
    "~/Library/Logs/Encore",
    "~/Library/Preferences/com.scoresaber.encore.plist",
    "~/Library/Saved Application State/com.scoresaber.encore.savedState",
  ]
end
