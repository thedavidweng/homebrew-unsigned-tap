cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "6.0.1"
  sha256 arm:   "22e17236192b4edcea9d851fda6268cf9ee97395ba757b2252062fda689a1c8c",
         intel: "d722497e6bb1a691ebce7048ae8d710edca2bcd1e6dbfb3634094696cdb7d404"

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
