cask "uvtools" do
  arch arm: "arm64", intel: "x64"

  version "7.2.3"
  sha256 arm:   "45d6e4ad5e98bbb4f6daf4a86babf3b11b3dc9babead3ceb3f384dbd5e40432e",
         intel: "f84969cb8cb5fb3ecf0e1ed18cbd777be3f3a9ce5fb2e3b47a11c94aada1b48d"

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
