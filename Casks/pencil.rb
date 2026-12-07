cask "pencil" do
  version "4.1.0"
  sha256 "57148560caa56097402ee69b5abe530a31de7f4c36c31d1c37e71cfcf07c0dad"

  url "https://pencil.evolus.vn/dl/V#{version}.ga/Pencil-#{version}-universal.dmg"
  name "Pencil"
  name "The Pencil Project"
  desc "GUI prototyping tool"
  homepage "https://pencil.evolus.vn/"

  livecheck do
    url "https://pencil.evolus.vn/Downloads.html"
    regex(/href=.*?Pencil[._-]v?(\d+(?:\.\d+)+)[^"' >]*?\.dmg/i)
  end

  depends_on :macos

  app "Pencil.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Pencil.app"],
        must_succeed: false
  end

  zap trash: [
    "~/.pencil",
    "~/Library/Application Support/Pencil",
    "~/Library/Preferences/vn.evolus.pencil.plist",
  ]
end
