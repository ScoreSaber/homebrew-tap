cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.19"
  sha256 arm:   "188d78a8e4fa10ab95d41c564f7c7836b490e329d0981c4450a8c3cf02704a32",
         intel: "50eb475c6834b4982bac739a9a17a6d0460ce8957baab40ee95b9c01bb82d608"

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
