cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.14.7-stable"
  sha256 arm:   "84683dc94e8ecb28c7b2e06109b327b5c115afb6803612eee27b41c12f5446ad",
         intel: "4bb7f89cfab26687765d24b5ea8de933192bd95d2fed88332374efa4f36adc12"

  url "https://github.com/ClickHouse/ClickHouse/releases/download/v#{version}/clickhouse-macos#{arch}"
  name "Clickhouse"
  desc "Column-oriented database management system"
  homepage "https://clickhouse.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+[._-](lts|stable))$/i)
  end

  depends_on :macos

  binary "clickhouse-macos#{arch}", target: "clickhouse"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
