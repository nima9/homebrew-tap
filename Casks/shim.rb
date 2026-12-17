cask "shim" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.0"
  sha256 arm:   "3d3106bbb4b544dd1418a514b89e9fb625c5340afb12813a3e5802ab8b1e472f",
         intel: "8fa26f5ae102c9aab15b2db072eb2ddca569f0a4b45877f83308834c36b98fb1"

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
