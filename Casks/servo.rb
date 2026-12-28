cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-27"
  sha256 arm:   "9bc40ed635bbd2c0a7d747cc4ec33900938f722cc90eb04aa41c4b721c97cf4c",
         intel: "461bef5ffbba62a4c0e5b2bb3b97f87e3346e0bb4dfd5ac6a891902a5cce7b98"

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
