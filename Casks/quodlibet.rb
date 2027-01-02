cask "quodlibet" do
  version "4.8.0"
  sha256 "9b0e158ceec243a6bb407f2ef1b5b6ccc75409eb469d1a334ea625bc3a892c18"

  url "https://github.com/quodlibet/quodlibet/releases/download/release-#{version}/QuodLibet-#{version}.dmg"
  name "Quod Libet"
  desc "Music player and music library manager"
  homepage "https://quodlibet.readthedocs.io/"

  livecheck do
    url "https://quodlibet.github.io/appcast/osx-quodlibet.rss"
    strategy :sparkle
  end

  auto_updates true
  depends_on :macos

  app "QuodLibet.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/QuodLibet.app"],
        must_succeed: false
  end

  zap trash: [
    "~/.quodlibet",
    "~/Library/Preferences/io.github.quodlibet.quodlibet.plist",
    "~/Library/Saved Application State/io.github.quodlibet.quodlibet.savedState",
  ]
end
