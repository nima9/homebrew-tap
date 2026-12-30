cask "shim" do
  arch arm: "arm64", intel: "x86_64"

  version "2.3.0"
  sha256 arm:   "5a18c09917fecf3bcb3d4f288a1c4bc85f709f9500ce8baf08b30c701284f065",
         intel: "138c627473e7ba8d7401dc00f8270989594289a1de5b3c2fcd8ace588be94fc1"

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
    "~/Library/Containers/app.useshim.app.finder-menu",
    "~/Library/LaunchAgents/app.useshim.app.plist",
    "~/Library/LaunchAgents/com.user.capsdelayfix.plist",
    "~/Library/Logs/shim",
    "~/Library/Preferences/app.useshim.app.plist",
  ]
end
