cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-03"
  sha256 arm:   "582fb86c456d02de1700a3ddc0a26950f0895b60f867dd06f4ac6d4e6df2b231",
         intel: "7398dd735f00bd2b59e149ecffe48b948a8ec8a9ecfaefc82500ed2034945aa5"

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
