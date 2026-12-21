cask "seamonkey" do
  version "2.53.25"

  language "cs" do
    sha256 "23dec32561a05f95a92cca24533dfadf0329c7f105121965a5fe22fd38952d7b"
    "cs"
  end
  language "de" do
    sha256 "6d6b2de6c1b67053621d23f086c1a636ad8b664d653656a2e70e21a12c7befac"
    "de"
  end
  language "el" do
    sha256 "024fbc1022ca3db9fb33c9de0485db6b347c4c055e956a41df9249e67223e23f"
    "el"
  end
  language "en-GB" do
    sha256 "f2400d400df075732712277808eaca9046d1e937fefd48a3b6bdc4f66ad4d242"
    "en-GB"
  end
  language "en-US", default: true do
    sha256 "85b19578e1b12ef5bbbd113db8b141f30d855f432f3dc063ee025cf315def57d"
    "en-US"
  end
  language "es-AR" do
    sha256 "0f64aac8ddb9fcfaacc06cb6d4ee2e5bc630c78a2028c0c2fb31b1aac125c137"
    "es-AR"
  end
  language "es-ES" do
    sha256 "64a174518fab75f8bc0ff6ceb98a5e60d5d5dbecd37b1eead6cbba83d1e92abb"
    "es-ES"
  end
  language "fi" do
    sha256 "ebd86dda4d78c12fafc5188230823aed24caf5e2b88e1d1710725f8743446933"
    "fi"
  end
  language "fr" do
    sha256 "ee1a9ffaf79e59e796b104531992dce72478840c3bda30ae1a5b8eb170a4696f"
    "fr"
  end
  language "hu" do
    sha256 "8d53560f8af0452cfeb0783004cbd5afdaf4ae9398e60620007f91a48f555ec1"
    "hu"
  end
  language "it" do
    sha256 "269df6484f027f2c89a9460a1bbcfee4f541dfc736b7ff8d9d87ae973c7588e3"
    "it"
  end
  language "ja" do
    sha256 "484af6a1211386fda91a496a3a4fca0f36032956680d1d8cf104ccd715d8a2ce"
    "ja-JP-mac"
  end
  language "ka" do
    sha256 "bd7d47b7524a19ea739ea44de8ba0cb0c816e8449fe4e51dc12fab1803a1be02"
    "ka"
  end
  language "nl" do
    sha256 "c054b7bf045d66411e46ffe574ac98dacae1a519588f32da9802ac6c35d578cc"
    "nl"
  end
  language "no" do
    sha256 "a0b0eb9677a76f6fb25e1573553eb32fbb58f96cab8b5a0248bd98cef5976697"
    "nb-NO"
  end
  language "pl" do
    sha256 "0da8e26bcda050beaed2dce8305b90b84937063923aa55455fc96707faa53b96"
    "pl"
  end
  language "pt-BR" do
    sha256 "e8e2bf3f41c41ff7fb21d2408bb147eba0ea1c6bb99bf7a6b6679986002df8f9"
    "pt-BR"
  end
  language "pt" do
    sha256 "8704b54b9333f774aa63ab8602d7ab91446502584d53ce9dc2a27d63a09b1096"
    "pt-PT"
  end
  language "ru" do
    sha256 "bb0ee816590d1ea73ed0b50163d492654a7036169d4db01419d1989d5882d7c5"
    "ru"
  end
  language "sk" do
    sha256 "71f37a094780c5cd224536346b6d12975b21bec872a954a6a730b36ef07e8ba9"
    "sk"
  end
  language "sv" do
    sha256 "c8395738514824e2476567cbabf5c0c5fa89f32fc5fdc89bf3cf44c5dd41d993"
    "sv-SE"
  end
  language "zh-TW" do
    sha256 "38aa1c941a1776f71ef3d3160fb4afaa1e99dd7390690f697bdd9c68e0679a1c"
    "zh-TW"
  end
  language "zh" do
    sha256 "20ba7f4ec648ffc61a505e2bb6e3cb31fdd633d79a54c5d315daab70e995bd8b"
    "zh-CN"
  end

  url "https://archive.seamonkey-project.org/releases/#{version}/mac/#{language}/seamonkey-#{version}.#{language}.mac.dmg"
  name "SeaMonkey"
  desc "Development of SeaMonkey Internet Application Suite"
  homepage "https://www.seamonkey-project.org/"

  livecheck do
    url "https://www.seamonkey-project.org/releases/"
    regex(%r{href=.*?/seamonkey-(\d+(?:\.\d+)+)\.en-US\.mac\.dmg}i)
  end

  auto_updates true
  depends_on :macos

  app "SeaMonkey.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/SeaMonkey.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/SeaMonkey",
    "~/Library/Caches/SeaMonkey",
    "~/Library/Preferences/org.mozilla.seamonkey.plist",
    "~/Library/Saved Application State/org.mozilla.seamonkey.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
