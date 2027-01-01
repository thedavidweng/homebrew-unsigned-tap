cask "textadept" do
  version "13.2"
  sha256 "3e064ce522ce4156e7b8b9edef7cf9da127c1550c02c9573709101470db5dbd4"

  url "https://github.com/orbitalquark/textadept/releases/download/textadept_#{version}/textadept_#{version}.macOS.zip"
  name "Textadept"
  desc "Text editor"
  homepage "https://orbitalquark.github.io/textadept/"

  livecheck do
    url :url
    regex(/^textadept[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "Textadept.app"
  binary "ta"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Textadept.app"],
        must_succeed: false
  end

  zap trash: [
    "~/.textadept",
    "~/Library/Saved Application State/com.textadept.savedState",
  ]
end
