cask "openidea" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.63"
  sha256 arm:   "7efab6afa02dede5c2c5fde85a47ebe4a9d9a124d2a8df16042b94bd9c30850b",
         intel: "772917efa1bc6a70b3a52a5b4ebe75f4ff5d0178c11b93888ab0d1069873b13f"

  url "https://github.com/l0ng-ai/openidea/releases/download/v#{version}/OpenIDEA_#{version}_#{arch}.dmg"
  name "OpenIDEA"
  desc "IDE inspired by IntelliJ IDEA, rebuilt in Rust"
  homepage "https://openidea.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "OpenIDEA.app"
  binary "#{appdir}/OpenIDEA.app/Contents/Resources/bin/openidea"

  zap trash: [
    "~/Library/Application Support/ai.l0ng.openidea",
    "~/Library/Caches/ai.l0ng.openidea",
    "~/Library/HTTPStorages/ai.l0ng.openidea",
    "~/Library/Logs/ai.l0ng.openidea",
    "~/Library/Preferences/ai.l0ng.openidea.plist",
    "~/Library/Saved Application State/ai.l0ng.openidea.savedState",
    "~/Library/WebKit/ai.l0ng.openidea",
  ]
end
