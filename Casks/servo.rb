cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-15"
  sha256 arm:   "aea15678ceb5366f5e79cdcdbeb04fe66dc4557e2f01d9775a5939a260b6678e",
         intel: "dac3cac2e91d5ceccaffd57803deb0cad6cf7fba5eb95fc95233b9f330ea9452"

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
