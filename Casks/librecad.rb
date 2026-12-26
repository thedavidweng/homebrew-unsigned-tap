cask "librecad" do
  arch arm: "-arm64"

  version "2.2.1.7"
  sha256 arm:   "5521b327d0d57f50d7598060d2454186482aa190ae7704b81d14d3b0bd6a9592",
         intel: "e4c83ffd20d86e77faa6f9cabe5f3c7ae37246b94e39cc1733f2c6060a636e9d"

  file_version = version.csv.second || version.csv.first
  url "https://github.com/LibreCAD/LibreCAD/releases/download/v#{version.csv.first}/LibreCAD-v#{file_version}#{arch}.dmg"
  name "LibreCAD"
  desc "CAD application"
  homepage "https://librecad.org/"

  livecheck do
    url :url
    regex(/^LibreCAD[._-]v?(\d+(?:[.-]\d+)+(?:-\d+-g\h+)?)#{arch}\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        tag = release["tag_name"]&.delete_prefix("v")

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next tag if match.blank?

          if match[1] == tag
            tag
          else
            "#{tag},#{match[1]}"
          end
        end
      end.flatten
    end
  end

  depends_on :macos

  app "LibreCAD.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/LibreCAD.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/LibreCAD",
    "~/Library/Preferences/com.librecad.LibreCAD.plist",
    "~/Library/Saved Application State/com.yourcompany.LibreCAD.savedstate",
  ]
end
