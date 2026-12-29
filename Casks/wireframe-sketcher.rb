cask "wireframe-sketcher" do
  arch arm: "arm64", intel: "x86_64"

  version "7.5.1"
  sha256 arm:   "d922534ae5fcc5d670fee71b19585166d867bae6da9f00d32187d3855b02f6c2",
         intel: "9f209d57b7a4d0911d182ce7fa93d4ce613ad1befac48e896fad9caa08229b8b"

  url "https://wireframesketcher.com/downloads/studio/dist/WireframeSketcher-#{version}-macosx.#{arch}.zip"
  name "WireframeSketcher"
  desc "Tool for creating wireframes, mockups and prototypes"
  homepage "https://wireframesketcher.com/"

  livecheck do
    url "https://wireframesketcher.com/updates/"
    regex(/Current\s+version\s+is\s+v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "WireframeSketcher.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/WireframeSketcher.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Documents/WireframeSketcher",
    "~/Library/Preferences/com.wireframesketcher.studio.plist",
    "~/Library/Saved Application State/com.wireframesketcher.studio.savedState",
  ]
end
