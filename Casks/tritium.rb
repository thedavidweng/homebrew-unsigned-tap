cask "tritium" do
  arch arm: "arm64", intel: "x86"

  version "5.1.0"
  sha256 arm:   "b2da0504a07a7719a24d2ad8c3582f13268e7c1a6b1a947be28057d7ddbf3e94",
         intel: "3e48ef6b2197399fb4c994a1d1aa65aa129d7f5bc3aa65f33dec0e514092fb7b"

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
