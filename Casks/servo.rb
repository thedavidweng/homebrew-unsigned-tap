cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-07"
  sha256 arm:   "419147987dfffa8df151854681795c5108ff25d33d18f7ad5cd59019f2bb8fba",
         intel: "45bce2128e6cb730d8ff84a250db3f1dbc23ae3277203b473452cece7cc0e725"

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
