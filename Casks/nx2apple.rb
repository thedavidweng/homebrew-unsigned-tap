cask "nx2apple" do
  version "1.5.5"
  sha256 "3ce5512642b4904a92842bc97ab19e474e7a75e398fcd86a5e60b5c3877b4671"

  url "https://github.com/LNPANDY/NX2Apple/releases/download/v#{version}/NX2Apple-macOS-arm64.zip"
  name "NX2Apple"
  desc "Build and run Switch games natively on Apple Silicon and iOS"
  homepage "https://lnpandy.github.io/NX2Apple/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NX2Apple.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/NX2Apple.app"],
        must_succeed: false
  end

  uninstall quit: "org.nxnative.NSPortBuilder"

  zap trash: [
    "~/Library/Application Support/org.nxnative.NSPortBuilder",
    "~/Library/Caches/org.nxnative.NSPortBuilder",
    "~/Library/Preferences/org.nxnative.NSPortBuilder.plist",
    "~/Library/Saved Application State/org.nxnative.NSPortBuilder.savedState",
  ]
end
