cask "shim" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.2"
  sha256 arm:   "4fc46674c895eaf8a7d9ec9ccae2e583961e5203683bc4ce4aab361bb1530b16",
         intel: "b6a892473b4dc1607461bd82c9cb4a3223e9de6a91eff90e7ef246b360479cb9"

  url "https://downloads.useshim.app/updates/#{version}/shim-#{arch}.zip"
  name "Shim"
  desc "Native macOS window and browser tab switcher"
  homepage "https://useshim.app/"

  livecheck do
    url "https://downloads.useshim.app/updates/appcast-#{arch}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Shim.app"
  binary "#{appdir}/Shim.app/Contents/MacOS/shim"

  uninstall quit: "app.useshim.app"

  zap trash: [
    "~/.config/shim",
    "~/Library/Application Support/shim",
    "~/Library/LaunchAgents/app.useshim.app.plist",
    "~/Library/LaunchAgents/com.user.capsdelayfix.plist",
    "~/Library/Logs/shim",
    "~/Library/Preferences/app.useshim.app.plist",
  ]
end
