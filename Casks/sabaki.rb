cask "sabaki" do
  minimum_macos = :big_sur

  arch arm: "arm64", intel: "x64"

  on_big_sur do
    version "0.52.2"
    sha256 arm:   "e2cf00aa5ca0c2a675db847978466ba87ac2af9db33209ba7774be545b0f904c",
           intel: "5e1a38772cc6926b1880341df128ae2f6172b29128cbb206782c84df6d7ec743"

    url "https://github.com/SabakiHQ/Sabaki/releases/download/v#{version}/sabaki-v#{version}-mac-#{arch}.7z"

    livecheck do
      skip "Newer releases require macOS Monterey or later"
    end
  end
  on_monterey :or_newer do
    version "0.60.3"
    sha256 arm:   "ab36bc11fd971bedb704f56d6880d29d91c6edd052c6b0e1f180df3e67788d98",
           intel: "80a1c16c45f1ede28a30a846e001ed35657ed0be6f1aaaedf13060beb5d2d524"

    url "https://github.com/SabakiHQ/Sabaki/releases/download/v#{version}/sabaki-v#{version}-mac-#{arch}.dmg"

    livecheck do
      url :url
      strategy :github_latest
    end
    minimum_macos = :monterey
  end

  name "Sabaki"
  desc "Go board and SGF editor"
  homepage "https://sabaki.yichuanshen.de/"

  depends_on macos: minimum_macos

  app "Sabaki.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Sabaki.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Sabaki",
    "~/Library/Preferences/de.yichuanshen.sabaki.plist",
    "~/Library/Saved Application State/de.yichuanshen.sabaki.savedState",
  ]
end
