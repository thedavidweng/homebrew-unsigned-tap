cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-05"
  sha256 arm:   "1a547eeb4fa9d21da90f7f9490af77921a9ef7d55bbf9443e309e6164f44df64",
         intel: "6046611bdd817a49cc377232026853f1cb7a24fd14081262cd730ca6ee69e465"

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
