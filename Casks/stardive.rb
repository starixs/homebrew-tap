cask "stardive" do
  version "0.0.26"
  sha256 "1b029dc92b9f13895af607341d8f9aed35be48716d893f6ff555d2f88b3fc2e7"

  url "https://github.com/starixs/StarDive/releases/download/v#{version}/StarDive-macOS.dmg",
      verified: "github.com/starixs/StarDive/"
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
