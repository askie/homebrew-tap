cask "mouse2agent" do
  version "0.4.2"
  sha256 "dcf6c7848f7bdde719f77fcf35384e861ffbd5a66aa75a43d3c635765abd80e2"

  url "https://mouse2agent.com/download/mouse2agent-#{version}-macos.dmg"
  name "Mouse2Agent"
  desc "Share one mouse and keyboard across computers, with AI control over MCP"
  homepage "https://mouse2agent.com/"

  livecheck do
    url "https://mouse2agent.com/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :monterey

  app "Mouse2Agent.app"
  binary "#{appdir}/Mouse2Agent.app/Contents/MacOS/mouse2agent"

  uninstall launchctl: "app.mouse2agent",
            quit:      "com.mouse2agent.app"

  zap trash: [
    "~/Library/Application Support/mouse2agent",
    "~/Library/LaunchAgents/app.mouse2agent.plist",
    "~/Library/Logs/mouse2agent.log",
    "~/Library/Logs/mouse2agent.old.log",
  ]
end
