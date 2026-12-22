cask "brr" do
  version "1.0.0"
  sha256 "b9b28e866e4b2a084d8d3b65e7c7f4c3e4bcd932c8767b960fd7b5fa470d9408"

  url "https://github.com/huy100408/brr/releases/download/v#{version}/Brr.zip"
  name "Brr"
  desc "Slows background apps and runs Roblox above the screen's refresh rate"
  homepage "https://huy100408.github.io/brr/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Brr.app"

  uninstall quit: "dev.brian.brr"

  zap trash: "~/Library/Preferences/dev.brian.brr.plist"
end
