cask "gonavi" do
  arch arm: "Arm64", intel: "Amd64"

  version "1.2.8"
  sha256 arm:   "88666e7ffb1e592f2649b9a7befb0caf4a65e4e79e66080676ecce13fa6a130b",
         intel: "4da05339d1b39b3ba51cbc8cabcab2a014b91d0e27d41c4b69334ad5b4123476"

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
