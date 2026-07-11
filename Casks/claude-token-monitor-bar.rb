cask "claude-token-monitor-bar" do
  version "1.4.0"
  sha256 "4d88e834439f2f39d91f4d4d4528fc01371d3cf9c025fa770e40d6bdb9eb00f0"

  url "https://github.com/HAOGRE/ClaudeTokenMonitorBar-macOS/releases/download/v#{version}/ClaudeTokenMonitorBar-v#{version}.dmg"
  name "ClaudeTokenMonitorBar"
  desc "Menu bar monitor for Claude Code token usage and costs"
  homepage "https://github.com/HAOGRE/ClaudeTokenMonitorBar-macOS"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ClaudeTokenMonitorBar.app"

  zap trash: [
    "~/Library/Application Scripts/com.haogre.claudetokenmonitor",
    "~/Library/Caches/com.haogre.claudetokenmonitor",
    "~/Library/Containers/com.haogre.claudetokenmonitor",
    "~/Library/HTTPStorages/com.haogre.claudetokenmonitor",
    "~/Library/Preferences/com.haogre.claudetokenmonitor.plist",
    "~/Library/Saved Application State/com.haogre.claudetokenmonitor.savedState",
  ]
end
