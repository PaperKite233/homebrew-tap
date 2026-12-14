cask "gonavi" do
  arch arm: "Arm64", intel: "Amd64"

  version "1.2.7"
  sha256 arm:   "3eacccd6123506817822b5cc1e2df533794b84bf32f80edae93268b354973b34",
         intel: "858d1183a4bbd640150a08718a00ef468ee1274a79f5990ba6c2efea32029d7f"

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
