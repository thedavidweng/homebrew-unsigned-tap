cask "iina+" do
  version "0.8.35"
  sha256 "de26263bea5c63076b60578a8fccdb20fb01e13911a9d49b715cd4e2aef2f966"

  url "https://github.com/xjbeta/iina-plus/releases/download/#{version}/IINA+.#{version}.zip"
  name "IINA+"
  desc "Extra danmaku support for iina (iina 弹幕支持)"
  homepage "https://github.com/xjbeta/iina-plus"

  auto_updates true
  depends_on macos: :ventura

  app "IINA+.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/IINA+.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.xjbeta.iina-plus",
    "~/Library/Caches/com.xjbeta.iina-plus",
    "~/Library/Preferences/com.xjbeta.iina-plus.plist",
    "~/Library/WebKit/com.xjbeta.iina-plus",
  ]

  caveats do
    "This IINA+ binary requires macOS 13.5 or later."
  end
end
