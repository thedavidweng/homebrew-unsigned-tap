cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-29"
  sha256 arm:   "a20372f5a73f2bb804c54b62b92f52b34077a97b7cb586a80fe524297ef1c323",
         intel: "ef24232808d4ec1dbe6014660802e278157348bcf60bc24c91eb9c99bbc7e74c"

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
