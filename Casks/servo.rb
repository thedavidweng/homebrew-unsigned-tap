cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-14"
  sha256 arm:   "7485bafdd4d04d56bbc0acb743320b8ad13f60b039ec9bcbca8742d97d76d78f",
         intel: "5e50f19633bbc0ba7fec077d8629ce6420db103f96ec4735add047b9a1b79283"

  url "https://github.com/servo/servo-nightly-builds/releases/download/#{version}/servo-#{arch}-apple-darwin.dmg"
  name "Servo"
  desc "Parallel browser engine"
  homepage "https://servo.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Servo.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Servo.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Servo"
end
