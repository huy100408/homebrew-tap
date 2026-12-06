# huy100408/homebrew-tap

Homebrew tap for [SentFinder](https://github.com/huy100408/SentFinder), which links Claude Code, Codex CLI and Hermes agents across your computers.

```bash
brew install --cask huy100408/tap/sentfinder
```

The cask installs the desktop app. For the `sentfinder` CLI (MCP server, autopilot), use the
[one-command installer](https://github.com/huy100408/SentFinder#install), which installs both.

SentFinder releases are not notarized yet
([huy100408/SentFinder#1](https://github.com/huy100408/SentFinder/issues/1)), so the cask clears
the download quarantine flag after install, the same as the official install script. Read
[`Casks/sentfinder.rb`](Casks/sentfinder.rb) before installing if you want to check exactly what it
does.

Update with `brew upgrade --cask sentfinder` (the app also updates itself). Uninstall with
`brew uninstall --cask sentfinder`; add `--zap` to remove settings too. Workspace folders are never
deleted.
