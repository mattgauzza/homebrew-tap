cask "gauzzadocs" do
  version "0.15.0"
  sha256 "ff18289f3e4185d3ec455dbfec72c22d2bdbafa1805a60c0d7f2c4513bcf3956"

  url "https://github.com/mattgauzza/gauzzaDocs/releases/download/v#{version}/gauzzaDocs-#{version}-mac-arm64.dmg"
  name "gauzzaDocs"
  desc "Local editor for docs, sheets, slides and PDFs that AI agents can edit live"
  homepage "https://github.com/mattgauzza/gauzzaDocs"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "gauzzaDocs.app"

  zap trash: [
    "~/Library/Application Support/gauzzaDocs",
    "~/Library/Preferences/app.gauzzadocs.desktop.plist",
    "~/Library/Saved Application State/app.gauzzadocs.desktop.savedState",
  ]

  caveats <<~EOS
    gauzzaDocs isn't notarized by Apple yet. The first time you open it, macOS says it
    can't verify the developer. Click Done, then open System Settings > Privacy & Security
    and click Open Anyway next to gauzzaDocs. You only do this once.
  EOS
end
