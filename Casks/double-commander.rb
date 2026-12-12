cask "double-commander" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.2.12"
  sha256 arm:   "f53bbe00ddb877458751f73d178aaef4be31050378bbe435205ffdd3ccf11496",
         intel: "c881fe0b8c54b81162297da1f22d057c917ce0495d1da8070438b7d66181a798"

  url "https://github.com/doublecmd/doublecmd/releases/download/v#{version}/doublecmd-#{version}.cocoa.#{arch}.dmg"
  name "Double Commander"
  desc "File manager with two panels"
  homepage "https://doublecmd.sourceforge.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Double Commander.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Double Commander.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Caches/doublecmd"
end
