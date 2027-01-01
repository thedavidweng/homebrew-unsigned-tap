cask "angry-ip-scanner" do
  arch arm: "Arm64", intel: "X86"

  version "3.12.3"
  sha256 arm:   "848f498b0c1419361937503c4bb47f9e3f0077eaa93527b08082af3bd0e2f0bd",
         intel: "7f3df83f40992600d5305017062e7628a21d2667722aec4537e6ab46bf2b5307"

  url "https://github.com/angryip/ipscan/releases/download/#{version}/ipscan-#{version}-mac#{arch}.zip"
  name "Angry IP Scanner"
  desc "Network scanner"
  homepage "https://angryip.org/"

  depends_on :macos

  app "Angry IP Scanner.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Angry IP Scanner.app"],
        must_succeed: false
  end

  zap :not_required
end
