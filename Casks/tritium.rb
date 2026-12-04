cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.0.0"
  sha256 arm:   "c892dbadfb09cdb61dc30e5e6ddbbb741be15f4e37a10b514a68db40137f2e5d",
         intel: "b8538422287b97b7b058083ee504da4ca4691ac557331287341ab48609660d38"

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
