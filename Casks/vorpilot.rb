cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.14.3"
  sha256 arm:   "5cc09870f1a44d87ed1b68ee7378cf26f6ba87c2fdcce4f11693b5d2002283b3",
         intel: "fc8b8a6826b6019a91a3e212de30390eb807ca8fdc599c4bdcd411ae7f652335"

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
