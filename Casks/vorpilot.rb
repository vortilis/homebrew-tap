cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.14.2"
  sha256 arm:   "34bc73e0104eed0cee1fa9d897f01a38de0d5f748d6d4c9952bf43b1dc52059e",
         intel: "dc41ffb6ef793e403be5867ca4eb15afe9ed058e01e519cef04fa9c4a97b1410"

  url "https://github.com/vortilis/vorpilot/releases/download/v#{version}/vorpilot-darwin-#{arch}.dmg"
  name "VorPilot"
  desc "Kubernetes management desktop client"
  homepage "https://github.com/vortilis/vorpilot"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "VorPilot.app"

  zap trash: [
    "/Applications/VorPilot.app.old",
    "~/Library/Application Support/CrashReporter/vorpilot_*.plist",
    "~/Library/Application Support/VorPilot",
    "~/Library/Caches/com.vortilis.vorpilot",
    "~/Library/Logs/VorPilot",
    "~/Library/Preferences/com.vortilis.vorpilot.plist",
    "~/Library/WebKit/com.vortilis.vorpilot",
  ]
end
