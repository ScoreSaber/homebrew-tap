cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "d83d633a7eccd2523542bfa2373b6bb1bb75112ba78391480a373b3f9249ed1e",
         intel: "bc4584b865bc623b698dfa85e274c2847da9024dbd98253047e8502164b443c5"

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
