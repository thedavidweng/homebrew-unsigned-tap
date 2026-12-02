cask "chromedriver" do
  arch arm: "arm64", intel: "x64"

  version "158.0.8127.91"
  sha256 arm:   "151f6c7c60484ccd0ab8f91c4623efb0cc9d9f85c2ad22092694da8172e9c347",
         intel: "ae550aeea420fd53e69089bf3379aa00de7586ad7eb9237b533c74fe6941a5ae"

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
