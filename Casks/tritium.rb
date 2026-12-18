cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "6.0.0"
  sha256 arm:   "33c702447930df2b9f08364514dfc53798e88708d3ce37ae7e11b67e75db98ff",
         intel: "7b11285db4fe2446cdc469f7ba49c5f9cf9375af54895653364909258d557dc4"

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
