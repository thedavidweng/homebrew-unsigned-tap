cask "uvtools" do
  arch arm: "arm64", intel: "x64"

  version "7.2.0"
  sha256 arm:   "cf16739397ec83395c86f31a5c4ec5670d45953b7ee72613935cbb72dac0eb16",
         intel: "e04a8f0988b96a3b7d76a4e804d4911ff40d9b8cc7cb9d41d170ac818e8851a9"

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
