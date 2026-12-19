cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.16"
  sha256 arm:   "5f1be41ebd2458b5f08d0d69b6abc0e1a36d43e3b172e8bf4f8eb9441b6903c9",
         intel: "8541a6fda733fd161d875e635e72743a4eeef33033284a7d43f20e13726a9f6c"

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
