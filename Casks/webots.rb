cask "webots" do
  version "R2027a"
  sha256 "869d8a21562c04dc26544b00738105f18d417d66c8fd9fdc7d225f9d9799156a"

  url "https://github.com/cyberbotics/webots/releases/download/#{version}/webots-#{version}.dmg"
  name "Cyberbotics Webots Robot Simulator"
  name "Webots"
  desc "Open source desktop application used to simulate robots"
  homepage "https://www.cyberbotics.com/"

  livecheck do
    url :url
    regex(/([\w._-]+)/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Webots.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Webots.app"],
        must_succeed: false
  end

  uninstall quit: "com.cyberbotics.webots"

  zap trash: [
    "~/Library/Application Support/Cyberbotics/Webots",
    "~/Library/Caches/Cyberbotics/Webots",
    "~/Library/Preferences/com.cyberbotics.Webots-#{version}.plist",
  ]
end
