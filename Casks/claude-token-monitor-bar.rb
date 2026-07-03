cask "claude-token-monitor-bar" do
  version "1.3.0"
  sha256 "4cb816d81019f9cd94d9acd5e25cb91736e5ae7f5be080691e273c113aef391b"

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
