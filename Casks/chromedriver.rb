cask "chromedriver" do
  arch arm: "arm64", intel: "x64"

  version "158.0.8127.107"
  sha256 arm:   "922f9ebd7929d3b82196294e359725edbf5ebae99a6dcd7d6f171a8a581be4e2",
         intel: "feb91e12cd68ce647ca880966c17a7ce9c3f71e206ec864d60b0c13934674392"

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
