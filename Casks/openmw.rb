cask "openmw" do
  arch arm: "arm64", intel: "x86_64"

  version "0.52.0"
  sha256 arm:   "3dd05cd6bba66f634ccedfe01ead96a2c8ab9b8522faa207c91e8e45c46141ae",
         intel: "23651f7b835834e41f01bb7b0622f1f33952ff83edef61ed76c1030af20ff35d"

  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :ventura
  end

  url "https://github.com/OpenMW/openmw/releases/download/openmw-#{version}/OpenMW-#{version}-macOS-#{arch}.dmg"
  name "OpenMW"
  desc "Open-source open-world RPG game engine that supports playing Morrowind"
  homepage "https://openmw.org/"

  livecheck do
    url :url
    regex(/openmw[._-]v?(\d+(?:\.\d+)+)/i)
    strategy :github_latest
  end

  depends_on :macos

  app "OpenMW.app"
  app "OpenMW-CS.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/OpenMW.app"],
        must_succeed: false
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/OpenMW-CS.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/openmw",
    "~/Library/Preferences/openmw",
    "~/Library/Preferences/org.openmw.openmw.plist",
    "~/Library/Saved Application State/org.openmw.*.savedState",
  ]
end
