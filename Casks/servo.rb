cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-11-29"
  sha256 arm:   "c7256d39a3effa1d6df8a0a1d50d8de7d28210c5ac94530ec9a89e2f1af2b030",
         intel: "6ba0cdb18f0a6f5748b04b2aa46c40191ef7b91af3b9268fa26286b8a69e996f"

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
