cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "443ce03ae25d4d178963cd7f8588fd474192387a4a8f77da9ff5e689a944630b",
         intel: "75a45bbaecf3c4c1d48cff579c111455721bad4860f0cad1888dca8df9095f9d"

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
