cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.4.0"
  sha256 arm:   "5f413b3513ea2fadc2cebc11ec8fc0fef39ef7d7ba64a4a7f0b51820860fdbc9",
         intel: "e514fad2f6e1a8c31ec3c63da98c13ae794455d60279038e4f144f6ab53c3fca"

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
