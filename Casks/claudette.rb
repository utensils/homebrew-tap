cask "claudette" do
  arch arm: "aarch64", intel: "x64"

  version "0.30.0"
  sha256 arm:   "b251bc8a2f059e11335ca59fbd37dd8e24cea09594d7e2809ae988d05bb7d9f3",
         intel: "c31242f4b5fb062a7a81bae61427d7dd080b7c3dfd18b3ed54d1ab4b67dc8c41"

  url "https://github.com/utensils/Claudette/releases/download/v#{version}/Claudette_#{version}_#{arch}.dmg"
  name "Claudette"
  desc "Desktop orchestrator for parallel Claude Code agents"
  homepage "https://github.com/utensils/Claudette"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Claudette.app"

  zap trash: [
    "~/.claudette",
    "~/Library/Application Support/claudette",
    "~/Library/Caches/com.claudette.app",
    "~/Library/HTTPStorages/com.claudette.app",
    "~/Library/Preferences/com.claudette.app.plist",
    "~/Library/Saved Application State/com.claudette.app.savedState",
    "~/Library/WebKit/com.claudette.app",
  ]
end
