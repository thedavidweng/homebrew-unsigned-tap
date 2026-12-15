cask "wireframe-sketcher" do
  arch arm: "arm64", intel: "x86_64"

  version "7.5.0"
  sha256 arm:   "bb3920235be11e9fa3796a43f3b085529eb24cb3a81f2e1672f356e479a590f2",
         intel: "7fb6566a11ef71d11c49a2f43b5cf8c53e615d210c511987ebf4c6479e421ead"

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
