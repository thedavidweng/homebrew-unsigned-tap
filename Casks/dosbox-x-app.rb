cask "dosbox-x-app" do
  arch arm: "arm64", intel: "x86_64"

  version "2027.01.01"
  sha256 arm:   "8bf350c3eb4f5b080b63bea61f12161c79863c2d841dbcbc99d0359229815089",
         intel: "fdf8267e7ab0139ad1cada705bc3c8d18bf8882bc92ced3ede05c46e9e288653"

  file_version = version.csv.second || version.csv.first
  url "https://github.com/joncampbell123/dosbox-x/releases/download/dosbox-x-v#{version.csv.first}/dosbox-x-macosx-#{arch}-#{file_version}.zip"
  name "DOSBox-X"
  desc "Fork of the DOSBox project"
  homepage "https://github.com/joncampbell123/dosbox-x"

  livecheck do
    url :url
    regex(/^dosbox-x-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      file_regex = /^dosbox-x-macosx?-#{arch}[._-]v?(\d+(?:\.\d+)+)\.zip$/i

      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        tag_match = release["tag_name"].match(regex)
        next unless tag_match

        asset = release["assets"].find { |item| item["name"].match?(file_regex) }
        next unless asset

        file_version = asset["name"].match(file_regex)[1]
        tag_version = tag_match[1]
        if tag_version == file_version
          tag_version
        else
          "#{tag_version},#{file_version}"
        end
      end
    end
  end

  depends_on :macos

  app "dosbox-x/dosbox-x.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/dosbox-x.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.dosbox-x.plist",
    "~/Library/Preferences/mapper-dosbox-x.map",
  ]
end
