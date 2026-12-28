cask "tidgi" do
  arch arm: "arm64", intel: "x64"

  version "0.20.0"
  sha256 arm:   "d6936f2f86514bcd68045f7a69d5b4294511790bd903bd6dc12fa9a1582bfed3",
         intel: "87b3c909f84ee44dc99ab0d2c934ca92ea46c2dd8363fba8b4355ff78b88d127"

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
