cask "uvtools" do
  arch arm: "arm64", intel: "x64"

  version "7.2.4"
  sha256 arm:   "b4bd6425ed97f052a0eae7d8f043bdf69da8faf5efbd20189fd8726e5264f18e",
         intel: "e6dcd854efca54193addf85e644e52e2b349ea71a97eb1114987c69902f882bd"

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
