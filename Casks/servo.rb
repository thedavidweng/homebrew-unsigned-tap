cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-25"
  sha256 arm:   "c959a01f3edcc51597c0b8eae8cbe8d23462ea62a78b04499ecb7158e753160f",
         intel: "3300c6bea61b01231ab7fa36c8a0678fc249b29a224c186f30197f5837d23607"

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
