cask "tidgi" do
  arch arm: "arm64", intel: "x64"

  version "0.23.0"
  sha256 arm:   "e213d8c76b846305f80b6a08060568ed9170d916bb8e62930f78d3132d5e5fbe",
         intel: "93184c387e6ca7b24886c10a908141c874291c2861b4e8ca01b96433baae50f1"

  file_version = version.split("-").first
  url "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v#{version}/TidGi-darwin-#{arch}-#{file_version}.zip"
  name "TidGi"
  desc "Personal knowledge-base app"
  homepage "https://github.com/tiddly-gittly/TidGi-Desktop"

  livecheck do
    url :url
    regex(/^\D*?(\d+(?:\.\d+)+.*)$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "TidGi.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/TidGi.app"],
        must_succeed: false
  end

  uninstall quit: "com.tidgi"

  zap trash: [
    "~/Library/Application Support/TidGi",
    "~/Library/Caches/com.tidgi.app",
    "~/Library/Caches/com.tidgi.app.ShipIt",
    "~/Library/Preferences/com.tidgi.app.plist",
    "~/Library/Preferences/com.tidgi.plist",
    "~/Library/Saved Application State/com.microsoft.VSCode.savedState",
  ]
end
