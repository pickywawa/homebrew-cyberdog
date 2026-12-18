cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "079695f14a48ca1a85072d65dc7f4e4fee28b6c4e685125abe484a8a5ddf6f39",
         intel: "c0e2d952d98ba4c83e04e07aa7b6478c86d73eb5803e0e771b7c8749dfa53092"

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
