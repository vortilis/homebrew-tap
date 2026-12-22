cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.17.0"
  sha256 arm:   "e1dc078da56dda9ba03663fc1b1155a16855844e8f69067fc0f900ebc2beac84",
         intel: "d0353260a4c0bb701e36c8ba8f45fd2b13248fd81689ac3351e13ea0a72a1089"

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
