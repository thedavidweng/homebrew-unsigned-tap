cask "chromedriver@beta" do
  arch arm: "arm64", intel: "x64"

  version "160.0.8195.7"
  sha256 arm:   "5552f858a6b3984762bc7677c2be6bcd5b9af61856b6930bc30cc147e94dbbc1",
         intel: "11a13d6bf9ffd40cb7c6b2775f3cf4eef2d62e2c26d7316edbacd9b231e4b5fb"

  url "https://storage.googleapis.com/chrome-for-testing-public/#{version}/mac-#{arch}/chromedriver-mac-#{arch}.zip"
  name "ChromeDriver"
  desc "Automated testing of webapps for Google Chrome"
  homepage "https://chromedriver.chromium.org/"

  livecheck do
    url "https://googlechromelabs.github.io/chrome-for-testing/last-known-good-versions.json"
    strategy :json do |json|
      json.dig("channels", "Beta", "version")
    end
  end

  conflicts_with cask: "chromedriver"
  depends_on macos: :ventura

  binary "chromedriver-mac-#{arch}/chromedriver"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
