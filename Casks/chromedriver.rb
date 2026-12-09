cask "chromedriver" do
  arch arm: "arm64", intel: "x64"

  version "159.0.8154.59"
  sha256 arm:   "18a07cb9cc5585c70dd4fabd5b490825a74e43b73f49fda4e7881956a3d1da07",
         intel: "8e581de1cffe9691a8dc8ef70fb23c44649b4f569370524a27ac49f1807a5952"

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
