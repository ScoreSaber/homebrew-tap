cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.14"
  sha256 arm:   "f53330104652e9802327587282d1580cf1f50d798d014b9b1c4dbcfc0ea209ec",
         intel: "4c40beb792d848601a8ebc21848e72b3c9ec3752fae03e3d6c0947ca42a0bbcd"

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
