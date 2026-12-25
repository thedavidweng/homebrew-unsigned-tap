cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "6.0.2"
  sha256 arm:   "73571071b2cbc2d8e95b4ce3c8afaab9755f28d9f98b6d9006a6eeefcb9df860",
         intel: "54adf94f7f8a2dbc728bf18803ecf3b8ae8db1cbf035e9be3c198717f6d0460c"

  url "https://tritium.legal/static/releases/tritium-macos-#{arch}.#{version}.zip"
  name "Tritium"
  desc "Integrated drafting environment for legal professionals"
  homepage "https://tritium.legal/"

  livecheck do
    url "https://tritium.legal/version"
    strategy :page_match, &:strip
  end

  auto_updates true
  depends_on :macos

  app "tritium.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/tritium.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/com.Tritium-Legal.tritium"
end
