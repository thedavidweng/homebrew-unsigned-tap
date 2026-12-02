cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "4.0.0"
  sha256 arm:   "b2c0495b75c77e307f58f6c9a294ec732be9d69398eafcd85557cca801d12a5d",
         intel: "63c3cc081ccf274498daa38aa28994e58456f849941a5b7c1a1d71d6d2681064"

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
