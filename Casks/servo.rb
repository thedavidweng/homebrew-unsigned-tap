cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-28"
  sha256 arm:   "89e207f9a9d0c2a4586bc0b7e5a04c57b1219e3f5f0ae026d38d69ae2cd5e33b",
         intel: "71a4c0363b55c4e7959c61d6a4e8e5aa58e3e9429b507318cab7bc3449307e53"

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
