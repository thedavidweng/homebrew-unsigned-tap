cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-31"
  sha256 arm:   "c90aa8fe04ad7f6a0b9f9ee4afa21727b955f16054a55bd1b4608ca0bccc31e0",
         intel: "f1123ff004389dc5c9947f9a9964c92162629add357b0267ac0626d2d06dd1a0"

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
