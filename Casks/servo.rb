cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-11-28"
  sha256 arm:   "a3e3b175000759c74d59967573d165fd1824015cff8b57637407e5264d85e4e9",
         intel: "20fa5274cbd34f84937aa8736ee63258cef954e5bfc31aa669146ed92bb53cd2"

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
