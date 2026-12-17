cask "chromedriver@beta" do
  arch arm: "arm64", intel: "x64"

  version "161.0.8219.4"
  sha256 arm:   "8eeaa59a4665b5bb325b97e57737908ae6533ad9cf512d40d8ecd7d8a64f268c",
         intel: "768e74e33a9792c07443083a079c7fe3cb8ca0f3af630b16e32b8e825aacb82a"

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
