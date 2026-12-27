cask "stardive" do
  version "0.0.27"
  sha256 "abc260c2485969fd040b2ee51d0ab25399e0d0eddcdd6e971e33334541aba9e8"

  url "https://github.com/starixs/StarDive/releases/download/v#{version}/StarDive-macOS.dmg"
  name "StarDive"
  desc "Native voice-controlled desktop agent for macOS"
  homepage "https://starixs.github.io/StarDive/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "StarDive.app"

  zap trash: [
    "~/.config/stardive",
    "~/.stardive",
    "~/Library/Application Support/StarDive",
    "~/Library/Logs/StarDive",
    "~/Library/Preferences/com.starixs.StarDive.plist",
  ]
end
