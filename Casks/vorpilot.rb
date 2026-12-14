cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.15.0"
  sha256 arm:   "73f7f84c732a8ab021f76f889389385c154fa78c4950862e86af291539ebc7d3",
         intel: "dce1f37e1ad387e87e3cbff8ed2c5737095a277d11a6558dc9d7a94517540f49"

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
