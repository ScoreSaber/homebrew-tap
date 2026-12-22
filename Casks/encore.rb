cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.18"
  sha256 arm:   "fba4f899cc1d464c70f6910f05f32022eef975ae4f31698e614700cdf2997457",
         intel: "c851b5b8767e12035b1acfdbd9d715f68a25c9396f22ab5c87578fa689187fed"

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
