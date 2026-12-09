cask "encryptme" do
  version "4.4.3"
  sha256 "c9e8b7e83ce5e68d61ac1bbe0af1121dc62e16baed99b4ab34a1575d7fc81718"

  url "https://static.encrypt.me/downloads/osx/updates/Release/EncryptMe-#{version}.dmg"
  name "EncryptMe"
  name "Cloak"
  desc "VPN and encryption software"
  homepage "https://encrypt.me/"

  livecheck do
    url "https://www.getcloak.com/updates/osx/public/"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "EncryptMe.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/EncryptMe.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.bourgeoisbits.cloak.agent",
    "~/Library/Caches/com.bourgeoisbits.cloak.agent",
    "~/Library/HTTPStorages/com.bourgeoisbits.cloak.agent",
    "~/Library/HTTPStorages/com.bourgeoisbits.cloak.agent.binarycookies",
    "~/Library/Preferences/com.bourgeoisbits.cloak.agent.plist",
    "~/Library/WebKit/com.bourgeoisbits.cloak.agent",
  ]
end
