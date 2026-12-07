cask "sentfinder" do
  version "0.5.1"
  sha256 "fbf94efbc60f0af276da542a1bff8828d1b4bebc7479968c5f5eacb3cda529c3"

  url "https://github.com/huy100408/SentFinder/releases/download/v#{version}/SentFinder-macos-universal.dmg"
  name "SentFinder"
  desc "Links Claude Code, Codex CLI and Hermes agents across computers over P2P"
  homepage "https://huy100408.github.io/SentFinder/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "SentFinder.app"

  uninstall quit: "dev.sentfinder.app"

  zap trash: [
    "~/Library/Application Support/dev.sentfinder.app",
    "~/Library/Application Support/SentFinder",
    "~/Library/Caches/dev.sentfinder.app",
    "~/Library/LaunchAgents/SentFinder.plist",
    "~/Library/Preferences/dev.sentfinder.app.plist",
    "~/Library/WebKit/dev.sentfinder.app",
  ]

  caveats <<~EOS
    The sentfinder command-line tool (MCP server, autopilot) is a separate download.
    Install both the app and the CLI with:
      curl -fsSL https://raw.githubusercontent.com/huy100408/SentFinder/main/scripts/install-macos.sh | bash
    or download sentfinder-macos-arm64 / sentfinder-macos-x64 from
      https://github.com/huy100408/SentFinder/releases/latest

    Workspace folders are never removed by `brew uninstall` or `--zap`.
  EOS
end