cask "cyberdog" do
  arch arm: "arm64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "08ebf4d02297c7644b5eb47fb8b36f072b871f6e4aa0438a84a53a8e962ceddc",
         intel: "efeefcf864f7312a28c6e5d40b7c467fddd57e808f023e5b8ef4809c458d18c0"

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
