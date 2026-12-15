cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.5.0"
  sha256 arm:   "1846a200164bd5173b6da5e0a98a36498ffb9cfeb821fdc793fe235b0e263293",
         intel: "cd8d5b70ce221cd85e5e36f03074f86b83c20d4fa8902ac66275fbe70225f14c"

  url "https://tritium.legal/static/releases/tritium-macos-#{arch}.#{version}.zip"
  name "Tritium"
  desc "Integrated drafting environment for legal professionals"
  homepage "https://tritium.legal/"

  livecheck do
    url "https://tritium.legal/version"
    strategy :page_match, &:strip
  end

  auto_updates true
  depends_on :macos

  app "tritium.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/tritium.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/com.Tritium-Legal.tritium"
end
