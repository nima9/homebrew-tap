cask "shim" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0"
  sha256 arm:   "36b8a13e9b1cb1c3163f1bf2c6d2427ab38b69bb38f94e1b2f280e75cc35b3a1",
         intel: "50b6c280d4f26c84b56073c670cc0d8603a911589277b3a1afeb05fe5c5c6f1e"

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
