cask "exfalso" do
  version "4.8.0"
  sha256 "552ed04a3a839f5c66cbc9c6394d41f10d7d77963ab8a0a3cd8b2136d2af7bcc"

  url "https://github.com/quodlibet/quodlibet/releases/download/release-#{version}/ExFalso-#{version}.dmg"
  name "Ex Falso"
  desc "Music tag editor"
  homepage "https://quodlibet.readthedocs.io/"

  livecheck do
    url "https://quodlibet.readthedocs.io/en/latest/downloads.html"
    regex(%r{href=.*?/ExFalso[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on :macos

  app "ExFalso.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/ExFalso.app"],
        must_succeed: false
  end

  zap trash: "~/.quodlibet"
end
