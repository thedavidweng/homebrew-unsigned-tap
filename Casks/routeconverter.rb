cask "routeconverter" do
  arch arm: "aarch64", intel: "x64"

  version "3.9"
  sha256 arm:   "6de0186a4b9239f98f7bbb7314d4bb49b559bffaf32acbf5d3a4d02b3f61018f",
         intel: "859311b6bc3d9b3208a9380053f1d64dbc57d8a62440e31b2725e52ebdce4029"

  url "https://releases.routeconverter.com/previous-releases/#{version}/RouteConverterMac-#{arch}.app.zip"
  name "RouteConverter"
  desc "GPS tool to display, edit, enrich and convert routes, tracks and waypoints"
  homepage "https://www.routeconverter.com/"

  livecheck do
    url "https://www.routeconverter.com/downloads/"
    regex(/RouteConverter\s+v?(\d+(?:\.\d+)+)\s*[·<]/i)
  end

  auto_updates true
  depends_on :macos

  app "RouteConverter.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/RouteConverter.app"],
        must_succeed: false
  end

  zap trash: "~/.routeconverter"
end
