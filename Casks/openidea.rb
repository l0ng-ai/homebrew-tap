cask "openidea" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.56"
  sha256 arm:   "b976c6f7b0d45d3eb980d87789fb717ad268cdef312679b047042bd67885a353",
         intel: "22fefa2599758d9b27b0f54da6691615cb210cc8c870a032a701c1a09b018d52"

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
