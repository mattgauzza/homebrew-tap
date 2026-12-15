cask "gauzzadocs" do
  version "0.10.2"
  sha256 "4f55aa4acb5bb8d17fa240f568b7a60c02eb9c61e9c0f33bbc8a81ef187ad656"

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
