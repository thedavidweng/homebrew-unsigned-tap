cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-16"
  sha256 arm:   "7704fbfdcf445256e5f8228eea1cc8ea2aeaa1e23c716b10a96400ccd13a5922",
         intel: "83c5d65ee8970663a37d4d848895a2ed68228f51fda9f44a63a7fc83e78f0947"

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
