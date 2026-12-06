cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "1.19.0"
  sha256 arm:   "ef1355bc35673136d0cec9aab424752b7f9d841131dd5b15af58a60331c66065",
         intel: "780ea05f7b862639abd2db97c46dfc558f3884c5b788e6422ca69515c6cf58d6"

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
