cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-10"
  sha256 arm:   "10aa4ca9dec391cc57a87f2fd9a1eeb5895a4cbc98bcb4abde61a2bbea85437f",
         intel: "4561a4cd5a3008f7038581607c9fbd213b0bf6b51eafb8d3a64b9fb77aa118b9"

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
