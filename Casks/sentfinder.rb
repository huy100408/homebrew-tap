cask "sentfinder" do
  version "0.5.0"
  sha256 "cbc4c1aacb3a28fb5d2b7c3d0710f6c470d19b84cdfdece40a47309e69b70434"

  url "https://github.com/huy100408/SentFinder/releases/download/v#{version}/SentFinder-macos-universal.dmg",
      verified: "github.com/huy100408/SentFinder/"
  name "SentFinder"
  desc "Links Claude Code, Codex CLI and Hermes agents across computers over P2P"
  homepage "https://huy100408.github.io/SentFinder/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "SentFinder.app"

  # Releases are not notarized yet (huy100408/SentFinder#1). Without this, macOS
  # blocks the first launch and the user has to find Open Anyway in System
  # Settings. Same step as scripts/install-macos.sh. Remove once notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SentFinder.app"],
                   sudo: false
  end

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
