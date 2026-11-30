cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "e71fcd11fba546dc77102216c14ff3ffcb08eeebb203d961f67f893b848ec004",
         intel: "c45a439a233e6312232acb8e561f7950e7185f6de9b253e911c34ebaead237e2"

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
