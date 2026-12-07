cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-06"
  sha256 arm:   "cd6a85c11a25be8d82e8f966ee157a1c6e2a05ba9665c06f115ef97f0db0f495",
         intel: "6167398cdbf9f951d5b6296a9fce35788d92d9ab015124c120e87b22ce4c17fb"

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
