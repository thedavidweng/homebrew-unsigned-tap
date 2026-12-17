cask "7777" do
  version "1.3.0"
  sha256 "32b71d80af7805516f9ebef64699c27d7d908ee1843a89f6db7d297964087638"

  url "https://releases.port7777.com/#{version}/macos/7777"
  name "7777"
  desc "Remote AWS database on local port 7777"
  homepage "https://port7777.com/"

  livecheck do
    url "https://releases.port7777.com/latest/version.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  binary "7777"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required

  caveats do
    requires_rosetta
  end
end
