cask "operadriver" do
  version "159.0.8154.34"
  sha256 "e0dba4c98b6cc104343916696e65dd60535de735f2a9bfe112fceecbeeca0f1e"

  url "https://github.com/operasoftware/operachromiumdriver/releases/download/v.#{version}/operadriver_mac64.zip"
  name "OperaChromiumDriver"
  desc "Driver for Chromium-based Opera releases"
  homepage "https://github.com/operasoftware/operachromiumdriver"

  livecheck do
    url :url
    regex(/^v?\.?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :ventura

  binary "operadriver_mac64/operadriver"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required

  caveats do
    requires_rosetta
  end
end
