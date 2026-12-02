cask "gonavi" do
  arch arm: "Arm64", intel: "Amd64"

  version "1.2.5"
  sha256 arm:   "ac8e5cf4666fcf4a09a707b7b71c2cd0a6ef0f4b693428aba7a69f744be9eb24",
         intel: "76ddbbb7684fe422931271ea2566dde6562c0547e2a45f294aeccda99192717b"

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
