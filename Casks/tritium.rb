cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.5.1"
  sha256 arm:   "e1a85475fd60084faf50a721c3573f4955966e2a48a8d3ef2404ef0e07479c1b",
         intel: "66c90c9efb8ae0a1b9b1e2e7e96b826bca8fb1d9b20918cb4acd5c89d1b036de"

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
