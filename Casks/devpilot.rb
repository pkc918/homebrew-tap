cask "devpilot" do
  version "0.2.2"
  sha256 "b574a0ac11ce1a2f17e1dbd85d666605aa1c30b7f846fdf6aafbbc7ba324391a"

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
