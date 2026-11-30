cask "gonavi" do
  arch arm: "Arm64", intel: "Amd64"

  version "1.2.4"
  sha256 arm:   "18b1553ec85fcceb6a566fd2587e6f09c0b9db94f29a9b90d8bf143a7829652d",
         intel: "067ec0f8f03398339754e29c10cb1cc0b417f74d91ef26ebffd95ebb6581effc"

  url "https://github.com/Syngnat/GoNavi/releases/download/v#{version}/GoNavi-#{version}-MacOS-#{arch}.dmg"
  name "GoNavi"
  desc "Multi-data-source database client with AI and MCP support"
  homepage "https://gonavi.org/"

  depends_on :macos

  app "GoNavi.app"

  zap trash: [
    "~/.gonavi",
    "~/Library/Application Support/com.wails.GoNavi",
    "~/Library/Caches/com.wails.GoNavi",
    "~/Library/HTTPStorages/com.wails.GoNavi",
    "~/Library/Preferences/com.wails.GoNavi.plist",
    "~/Library/Saved Application State/com.wails.GoNavi.savedState",
    "~/Library/WebKit/com.wails.GoNavi",
  ]
end
