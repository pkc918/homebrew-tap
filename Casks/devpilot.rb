cask "devpilot" do
  version "0.2.3"
  sha256 "e2546fcae857396e30b54ae38a6036e36a1663887cc2e886bc3ca6b08673f91a"

  url "https://github.com/pkc918/DevPilot/releases/download/v#{version}/DevPilot-v#{version}.dmg"
  name "DevPilot"
  desc "macOS port monitoring tool"
  homepage "https://github.com/pkc918/DevPilot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "DevPilot.app"

  zap trash: [
    "~/Library/Application Support/DevPilot",
    "~/Library/Caches/pkc918.DevPilot",
    "~/Library/HTTPStorages/pkc918.DevPilot",
    "~/Library/Preferences/pkc918.DevPilot.plist",
    "~/Library/Saved Application State/pkc918.DevPilot.savedState",
  ]
end
