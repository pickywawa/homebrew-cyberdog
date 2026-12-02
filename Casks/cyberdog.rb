cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "1.18.0"
  sha256 arm:   "8f3c9ae7e8d384df5143b819d729b0a7d01bae8b0eeee1fa90b7e396c3b24552",
         intel: "1a79a31f9dcd3946352631910df915cb78b7b133daea718b60b0cd840a6fb023"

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
