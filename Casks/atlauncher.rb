cask "atlauncher" do
  version "3.4.44.0"
  sha256 "a3b2957abaceb7d63e23e62637afb04a5be9a41de2c85d43ae200c6977471dd1"

  url "https://github.com/ATLauncher/ATLauncher/releases/download/v#{version}/ATLauncher-#{version}.zip"
  name "ATLauncher"
  desc "Minecraft launcher"
  homepage "https://atlauncher.com/"

  depends_on :macos

  app "ATLauncher.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/ATLauncher.app"],
        must_succeed: false
  end

  uninstall quit: "com.atlauncher.App"

  zap trash: [
    "~/Library/Preferences/com.atlauncher.App.plist",
    "~/Library/Saved Application State/com.atlauncher.App.savedState",
  ]
end
