cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.17"
  sha256 arm:   "030a41543dd1042f1592c46d9dffa457d4856aee1fd6f5aad6d773f03ef62c09",
         intel: "3acb1cb5de6d900e97530fafd519833adf95301e0f6a37297715b325a2ba1fed"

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
