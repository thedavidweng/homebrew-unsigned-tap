cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-08"
  sha256 arm:   "fddfa8a219637ad67993586862b68b0b55ef4f1bd6856561a4632c1c3ff269d8",
         intel: "ace6d78597af59ad9d2f662187dc2028a76a138784546c28de14ed89b59fd454"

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
