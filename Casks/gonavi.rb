cask "gonavi" do
  arch arm: "Arm64", intel: "Amd64"

  version "1.2.6"
  sha256 arm:   "e78ccd6df8062a5a7886f0b5509585ea0f8bf5eb2a1a5ca1fa01dd66020c0a32",
         intel: "4f502308efd030631422b3bca9d2893cd9c765ea6a006e5d89f4f36412f404bc"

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
