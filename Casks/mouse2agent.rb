cask "mouse2agent" do
  version "0.4.3"
  sha256 "2936bef7e8b371c7be06d19e2976355b73d03b6cbc53902b410a1142bc80deb1"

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
