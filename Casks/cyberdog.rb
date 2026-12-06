cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "1.21.2"
  sha256 arm:   "1b4e295a09068a83abbb77e9b3f2f0f250f47f938cc75cd1e4b3e72d56d39f3b",
         intel: "c58449af60e3594b73711b651bbec710a4b26bd4886fa171e5a5f8c7ea58498f"

  url "https://github.com/pickywawa/cyberdog/releases/download/v#{version}/Cyberdog-#{version}-mac-#{arch}.dmg"
  name "Cyberdog"
  desc "SSH/SFTP client with a built-in terminal and server health dashboard"
  homepage "https://pickywawa.github.io/cyberdog/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Cyberdog.app"

  zap trash: [
    "~/Library/Application Support/Cyberdog",
    "~/Library/Preferences/com.pickywawa.cyberdog.plist",
    "~/Library/Saved Application State/com.pickywawa.cyberdog.savedState",
  ]
end
