cask "ayugram" do
  on_big_sur :or_older do
    version "7.2.9"
    sha256 "b634e44b647d189f656d54e970e95d8afdc8371dd4b4124933732d3b91907a5b"

    url "https://github.com/AyuGram/AyuGramDesktop/releases/download/v#{version}/AyuGram.dmg"

    livecheck do
      skip "Legacy version for macOS Big Sur and earlier"
    end
  end
  on_monterey :or_newer do
    version "7.6.0"
    sha256 "e391bef031695c5c015a5a35016e93835a30e5220900b3f15c2cf788879b67ea"

    url "https://github.com/AyuGram/AyuGramDesktop/releases/download/v#{version}/AyuGram.dmg"
  end

  name "AyuGram"
  desc "Telegram client with ghost mode and message history"
  homepage "https://github.com/AyuGram/AyuGramDesktop"

  depends_on :macos

  app "AyuGram.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/AyuGram.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/AyuGram Desktop",
    "~/Library/Saved Application State/one.ayugram.AyuGramDesktop.savedState",
  ]
end
