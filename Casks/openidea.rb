cask "openidea" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.61"
  sha256 arm:   "8efe9b8b8b7887f2c6fa46a71f6324a392a63cd8d1e58aebb6ef017ff3af2d29",
         intel: "08c6b246b14e943eadd33f5b2d5242a54d44f4df67b2171d73fee18ee5327e76"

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
