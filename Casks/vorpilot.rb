cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.18.0"
  sha256 arm:   "882e5e58e8ce1501af6994e0734d3c874305c4356102051319b40769c269792d",
         intel: "93b1ed8a3428865ee00a55b19074a039a83adfde03b3a01e3cb0fd225dcd2f81"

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
