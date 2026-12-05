cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-04"
  sha256 arm:   "ae21bb3e3c3d0007aa0f4f6cc8bd872b7fcd4e7f3031f6a2381ef8de0f0eeb95",
         intel: "b1b644abfccad67aaebe10a9bb61a064013251cc590b78a8480f21910d7b225f"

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
