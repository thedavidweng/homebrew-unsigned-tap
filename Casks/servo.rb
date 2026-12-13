cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-12"
  sha256 arm:   "5c4cbdb9bee7e759d03b1e820ca8e5ee79262bcff27c7eeacddbf89cdc9d5e5d",
         intel: "a4f7bb54d6fc46dc08f8d62eddd237c119e317d890d1c7190015fd7a6d994f62"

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
