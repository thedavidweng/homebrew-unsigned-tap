cask "polyphone" do
  arch arm: "12", intel: "12_Intel"

  version "2.8.0"
  sha256 arm:   "79e4b103057a8cafad27a5442fb6b78a2ae2944e03a453c2167b2af80890662b",
         intel: "ec160d4be32420de797cf6f77b3562ba43f86db8a5c76149fdd5493d7a09100c"

  url "https://github.com/davy7125/polyphone/releases/download/#{version}/Polyphone_#{version}-macOS_#{arch}.dmg"
  name "Polyphone"
  desc "Soundfont editor for quickly designing musical instruments"
  homepage "https://www.polyphone.io/en"

  livecheck do
    url :url
    regex(/^Polyphone[._-]v?(\d+(?:\.\d+)+)[._-]macOS[._-]#{arch}\.dmg$/i)
    strategy :github_releases do |releases, regex|
      releases.reject { |release| release["draft"] || release["prerelease"] }.flat_map do |release|
        release["assets"].filter_map { |asset| asset["name"][regex, 1] }
      end
    end
  end

  depends_on macos: :monterey

  app "Polyphone.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Polyphone.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.polyphone.Polyphone.plist",
    "~/Library/Saved Application State/fr.polyphone.Polyphone.savedState",
  ]
end
