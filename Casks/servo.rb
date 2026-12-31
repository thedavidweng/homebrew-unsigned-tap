cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-30"
  sha256 arm:   "e51dfd15c2087e805fcb1825eaca313a56f743ffdbc4e48a5ac01cc0185db610",
         intel: "586e1f747fedc8175427d617324d0a99a85a7ce13320dec0d38dedd3bc8f6942"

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
