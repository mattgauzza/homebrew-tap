cask "gauzzadocs" do
  version "0.10.1"
  sha256 "0be1b687fc6096c847b272820fac5885ef8f0cf7512f1dda4d58759fe20e4674"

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
