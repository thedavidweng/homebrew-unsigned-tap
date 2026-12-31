cask "uvtools" do
  arch arm: "arm64", intel: "x64"

  version "7.2.5"
  sha256 arm:   "ef31e974faedf93d41b52f91d1940eddc963a52b6879ad6068fe9ecffd4f5c50",
         intel: "ad23cc0ce6d83976df931f68256b3df48ddfaf451e6de43a78b7c54d60f60ae0"

  url "https://github.com/sn4k3/UVtools/releases/download/v#{version}/UVtools_osx-#{arch}_v#{version}.zip"
  name "UVtools"
  desc "MSLA/DLP, file analysis, calibration, repair, conversion and manipulation"
  homepage "https://github.com/sn4k3/UVtools"

  auto_updates true
  depends_on macos: :ventura

  app "UVtools.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/UVtools.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.UVtools.plist",
    "~/Library/Saved Application State/com.UVtools.savedState",
  ]
end
