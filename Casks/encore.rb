cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.13"
  sha256 arm:   "eac3f3d4e9297497f0a83ef004e90441375ee8c3c705488a858a086bc5375ddd",
         intel: "d5eae649639c51ceea929ed50ee9b2280e31cd49d7df825a15b5fc30262b0951"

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
