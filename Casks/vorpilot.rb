cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.14.1"
  sha256 arm:   "3c35ec619466dfc8009b6084271a909a3bae3c3f7bf6463800e77f16c3649d3e",
         intel: "e7272f1589c7be5fe6b7eedcc66d92d7f747f69b7bb5277ac19bb437ea5dd4b2"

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
