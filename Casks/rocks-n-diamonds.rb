cask "rocks-n-diamonds" do
  version "4.4.3.0"
  sha256 "e1906a572a6b1dcc3bc48010c157a2f55fd6df15680242fd4208ad9a9662696c"

  url "https://www.artsoft.org/RELEASES/mac/rocksndiamonds/rocksndiamonds-#{version}-mac.dmg"
  name "Rocks'n'Diamonds"
  desc "Arcade-style game"
  homepage "https://www.artsoft.org/rocksndiamonds/"

  livecheck do
    url "https://github.com/ArtsoftEntertainment/rocksndiamonds.git"
    regex(/^(\d+(?:\.\d+){3})$/i)
    strategy :git
  end

  depends_on :macos

  app "Rocks'n'Diamonds.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Rocks'n'Diamonds.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Documents/Rocks'n'Diamonds",
    "~/Library/Saved Application State/org.artsoft.rocksndiamonds.savedState",
  ]
end
