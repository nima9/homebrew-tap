cask "shim" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.1"
  sha256 arm:   "afb3bc1caee194031128b4fc48d0a8210d4f6fe47915822148a5060b4010f7b6",
         intel: "9e254f1174f4676504c8e659ad42e4a4d92b64d5399745aaa93661ed643d2917"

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
