cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.10"
  sha256 arm:   "4e193f15bc08e168bc8fbc55421648696f7eff02e0736973f7e89563d5d7e7d1",
         intel: "bf1ba6fbe5de78d494061b450a211ae44aeeae004a8162103c1c37c93c42694e"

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
