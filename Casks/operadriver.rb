cask "operadriver" do
  version "158.0.8127.37"
  sha256 "c450b057264282ba012d0a1fc13d55ba488a6b99ac7f09b55572752353f035de"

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
