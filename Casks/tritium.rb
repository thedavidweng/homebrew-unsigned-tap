cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.3.0"
  sha256 arm:   "992ca97c1b1f82ffa12694ddab27466f3d70963c917422f0eaf2a4efd9ed834c",
         intel: "6a0146423781d86d9f82131ca7cd0f298322c310cd6dcb022c78198aa8001f98"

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
