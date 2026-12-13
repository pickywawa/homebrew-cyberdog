cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "2.2.2"
  sha256 arm:   "98e456b06be881a8ec204155cd879d05c17258b25c8dcc7b0a1a20d825896a66",
         intel: "f7f81ca0205dcaa6af2ccbd78e88c77b756df8de8c055f5e21edabbf556c62f7"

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
