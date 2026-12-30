cask "circuitjs1" do
  # NOTE: "1" is not a version number, but an intrinsic part of the product name
  arch arm: "arm", intel: "x86"

  version "5.1.0ts"
  sha256 arm:   "bb2692804ec01dd00e1aeec39bc5ec221cb9a401fe6bd8bfc573c7d62035a559",
         intel: "2ffbafcd9436392c6e6eae2b1f22545728791ec5339883fda76b3a758e02d38b"

  url "https://www.falstad.com/circuit/offline/CircuitJS1-#{version}-mac#{arch}.dmg"
  name "Falstad CircuitJS"
  desc "Electronic circuit simulator"
  homepage "https://www.falstad.com/circuit/"

  livecheck do
    url "https://www.falstad.com/circuit/offline/"
    regex(/href=.*?CircuitJS1[._-]v?(\d+(?:\.\d+)+[a-z]*)[._-]mac#{arch}\.dmg/i)
  end

  depends_on :macos

  app "CircuitJS1.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/CircuitJS1.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.falstad.CircuitJS1.plist",
    "~/Library/Saved Application State/com.falstad.CircuitJS1.savedState",
  ]
end
