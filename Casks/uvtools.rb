cask "uvtools" do
  arch arm: "arm64", intel: "x64"

  version "7.2.1"
  sha256 arm:   "3fd08607ec43f117ba7c06a2d6af29af5e2d030f7a6bded8240554c8bf6d7318",
         intel: "d986f3b93c226e798784865bfa0560b2839474747a6accc922ad9a6296cd2899"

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
