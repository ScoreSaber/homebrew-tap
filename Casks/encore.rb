cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.12"
  sha256 arm:   "3cb23f873265097b8664144d8add8908182faa3f11d03f4d0af9ef22e8dfdc0b",
         intel: "a39e9c50762dcf4405244f98492d66a62c9792a82c600321a96aa609e58d2205"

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
