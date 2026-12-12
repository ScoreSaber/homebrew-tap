cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.11"
  sha256 arm:   "566072a327f16517c5db110242accc235447c7440e952afab1a06332fd47705c",
         intel: "304a8b2ec28b600b4874f47c01c0cf220a637f79c0b00125163a5d83fec65454"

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
