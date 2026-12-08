cask "pyfa" do
  arch arm: "arm64", intel: "x86_64"

  version "2.71.0"
  sha256 arm:   "68b53a4572631f3aea03bc7bb30a91349c95c1cafe9663ee88913866b4a59835",
         intel: "5c6acbe2082b5b2f0ae18d85d15f6f6800454c4b015b16971add2478dffccf17"

  url "https://github.com/pyfa-org/Pyfa/releases/download/v#{version}/pyfa-v#{version}-mac-#{arch}.zip"
  name "pyfa"
  desc "Fitting tool for EVE Online"
  homepage "https://github.com/pyfa-org/Pyfa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "pyfa.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/pyfa.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Caches/org.pyfaorg.pyfa",
    "~/Library/Preferences/org.pyfaorg.pyfa.plist",
    "~/Library/Saved Application State/org.pyfaorg.pyfa.savedState",
  ]
end
