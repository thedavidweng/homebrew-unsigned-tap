cask "bisq" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.10.13"
  sha256 arm:   "be10de688d49d2e017afb4edf6b03d8137f9fbe60890294b2025f3a28c623dd1",
         intel: "1c31e0da8e6d67a3262f00edbf568e82f516a7eaf95502812922f31e714b274b"

  url "https://github.com/bisq-network/bisq/releases/download/v#{version}/Bisq-#{arch}-#{version}.dmg"
  name "Bisq"
  desc "Decentralised bitcoin exchange network"
  homepage "https://bisq.network/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Bisq.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Bisq.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Bisq",
    "~/Library/Saved Application State/io.bisq.CAT.savedState",
  ]
end
