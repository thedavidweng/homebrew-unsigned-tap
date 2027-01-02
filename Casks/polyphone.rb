cask "polyphone" do
  arch arm: "12", intel: "12_Intel"

  version "2.8.1"
  sha256 arm:   "591803b40418ddb57abae5ee23efa55411472e2dacf1f985fd24ecf2edcec076",
         intel: "60cac1ad8827ac4df22b58d6d870e3e0d4d161dfe57081841b6efc7de32e53c4"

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
