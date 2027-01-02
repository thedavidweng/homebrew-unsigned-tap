cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2027-01-01"
  sha256 arm:   "4dd0a7d855cb6f3990ae142649dd97ad89137d6d28d15dfb61142ddbca119522",
         intel: "b58b48ae2781fc9a072daace735eba7bb219e24690a302de01557b02f41eb15e"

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
