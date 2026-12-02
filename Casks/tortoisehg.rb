cask "tortoisehg" do
  version "7.2.5"
  sha256 "271e386c070b3a3d20e101e24b613870f0b2e5f251daf2c0288da6c15821cbc3"

  url "https://www.mercurial-scm.org/release/tortoisehg/macos/TortoiseHg-#{version}-mac-x64-qt5.dmg"
  name "TortoiseHg"
  desc "Tools for the Mercurial distributed revision control system"
  homepage "https://tortoisehg.bitbucket.io/"

  livecheck do
    url "https://www.mercurial-scm.org/release/tortoisehg/macos/"
    regex(/TortoiseHg-(\d+(?:\.\d+)*)-mac-x64-qt5\.dmg/i)
  end

  depends_on :macos

  app "TortoiseHg.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/TortoiseHg.app"],
        must_succeed: false
  end

  zap trash: "~/.config/tortoisehg.org"

  caveats do
    requires_rosetta
  end
end
