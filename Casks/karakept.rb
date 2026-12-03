cask "karakept" do
  version "3.0.1"
  sha256 "2673eef4ccb6e05d3b6ea7bb22bcf26e1057eb53b105d814af45c4757b1baaec"

  url "https://github.com/lmgarret/karakept-kmp/releases/download/v#{version}/Karakept-#{version}.dmg"
  name "Karakept"
  desc "Offline-first client for the Karakeep bookmark manager"
  homepage "https://github.com/lmgarret/karakept-kmp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Karakept.app"

  zap trash: [
    "~/.karakept",
    "~/Library/Saved Application State/com.karakept.app.savedState",
  ]

  caveats <<~EOS
    Karakept is not notarized by Apple, so macOS blocks the first launch.
    Allow it once in System Settings → Privacy & Security → "Open Anyway".
  EOS
end
