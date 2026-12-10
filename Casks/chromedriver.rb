cask "chromedriver" do
  arch arm: "arm64", intel: "x64"

  version "160.0.8195.19"
  sha256 arm:   "31e42fa78d61596507aebd514da530f17d7c00bcf3360fcb3715fd14d45193b1",
         intel: "7b3ee24dabd6cdb281b8fd67c8e60e14826206e624a2f80868def1625b65cb7b"

  url "https://storage.googleapis.com/chrome-for-testing-public/#{version}/mac-#{arch}/chromedriver-mac-#{arch}.zip"
  name "ChromeDriver"
  desc "Automated testing of webapps for Google Chrome"
  homepage "https://chromedriver.chromium.org/"

  livecheck do
    url "https://googlechromelabs.github.io/chrome-for-testing/last-known-good-versions.json"
    strategy :json do |json|
      json.dig("channels", "Stable", "version")
    end
  end

  conflicts_with cask: "chromedriver@beta"
  depends_on macos: :ventura

  binary "chromedriver-mac-#{arch}/chromedriver"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
