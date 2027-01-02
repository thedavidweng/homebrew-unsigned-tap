cask "cakebrewjs" do
  on_tahoe :or_older do
    version "2.102"
    sha256 "151be33f8d86b700d66324d595346eeefaf042d1ca69f34c775bceac4bfbf569"

    livecheck do
      skip "Legacy version for macOS Tahoe and earlier"
    end
  end
  on_golden_gate :or_newer do
    version "2.103"
    sha256 "325b237306adef57acee2008af480f4734d61ce56190a583eb8864e35b24b8d2"

    livecheck do
      url :url
      regex(%r{url=.*?/cakebrewjs[._-]v?(\d+(?:\.\d+)+)(?:[._-]Darwin)?\.dmg}i)
    end
  end

  url "https://downloads.sourceforge.net/cakebrewjs/Cakebrewjs-#{version}-Darwin.dmg"
  name "Cakebrewjs"
  desc "Homebrew GUI app"
  homepage "https://sourceforge.net/projects/cakebrewjs/"

  depends_on macos: :tahoe

  app "Cakebrewjs.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Cakebrewjs.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/cakebrewjs",
    "~/Library/Caches/cakebrewjs",
    "~/Library/Caches/CakebrewJs2App",
    "~/Library/Caches/shemeshg/Cakebrewjs2",
    "~/Library/Preferences/com.electron.cakebrewjs.helper.plist",
    "~/Library/Preferences/com.electron.cakebrewjs.plist",
    "~/Library/Preferences/com.shemeshg.Cakebrewjs2.plist",
  ]
end
