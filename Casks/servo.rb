cask "servo" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026-12-01"
  sha256 arm:   "995d67e496b5658d6f69058f7eaf724adfa57d850f5629c354885e70aeab7368",
         intel: "03c5279ce483de453750acb6e1423105830eb88482be68516af5609cf4611eab"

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
