cask "claude-token-monitor-bar" do
  version "1.3.1"
  sha256 "7bfa66dc0a975ac59e2fa474ba24fd4d0b1a726d2f3ac8454c29fc10355f9647"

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
