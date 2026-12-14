cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-13"
  sha256 arm:   "fb555a4633636a6da78709565529355175b6e709febb35b7ca82fc024eee94f4",
         intel: "3a80bc2e14c6a3d6483ead4459ff9b67427c1e87331441de0320d3b78e334f7a"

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
