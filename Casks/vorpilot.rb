cask "vorpilot" do
  arch arm: "arm64", intel: "amd64"

  version "0.20.0"
  sha256 arm:   "23da164948bfd8c95cdb7c559be6440c6c34aa5fe9db8482cc38265408c76e7f",
         intel: "5f7ef158b4aaeb43affd64a1cb9d05ea298279dcd5c2e5f6e0da1c556f7ec358"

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
