cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.2.0"
  sha256 arm:   "c901314882b0d73c301b368707a908adaae3cbaed6a843789ced74f34faacef3",
         intel: "efbaf81b5c099d829c94d53a57f659adc54e046fc0805c1840f97e50ad60c680"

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
