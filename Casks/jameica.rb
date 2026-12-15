cask "jameica" do
  arch arm: "-aarch64", intel: "64"

  version "2.14.0"
  sha256 arm:   "95af35ef8db1bb1722abb150484e45b346a95ac6785ffbf6f084eb67fe47fded",
         intel: "bc73d76484dd517404c110c69f5c11e49b77dbf6a00149e5899f5c5bb748760e"

  url "https://www.willuhn.de/products/jameica/releases/current/jameica/jameica-macos#{arch}-#{version}.zip"
  name "Jameica"
  desc "Application-platform written in Java containing a SWT-UI"
  homepage "https://www.willuhn.de/products/jameica/"

  livecheck do
    url "https://www.willuhn.de/products/jameica/download.php"
    regex(%r{href=.*?/jameica[._-]macos64[._-]v?(\d+(?:\.\d+)+)\.zip}i)
  end

  depends_on :macos

  # `audit_rosetta` assumes that an app contains at least one binary in the
  #  Contents/MacOS directory, so mitigate it by use of `artifact`.
  artifact "jameica.app", target: "#{appdir}/jameica.app"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: "~/.jameica.properties"
end
