cask "tidgi" do
  arch arm: "arm64", intel: "x64"

  version "0.15.1"
  sha256 arm:   "d4f0c1928e5efd0cca39f25a34d1e190cf74a2da22d674c3dc9777db6449ded8",
         intel: "c83d04ee141ba53bb74e5e7a5ff20981b0c8048ff549fe210154256cb84ba21c"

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
