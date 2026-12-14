cask "polyphone" do
  arch arm: "12", intel: "12_Intel"

  version "2.7.4"
  sha256 arm:   "bc5c3e9bc409f97ab95f5ebea3dc266e89137d94f59ef804bc8f6fdbe35bcd2b",
         intel: "1ea16a463a17392150a3711188a1ef256eab54e7e9a1e88ac21ade4e6d778622"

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
