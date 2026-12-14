cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.19.9-stable"
  sha256 arm:   "7c36ce4fa98d1496582ca36b202b48b077099f1d5852b1db2623afaa79ebea9d",
         intel: "eb240dcd2c2b9ba779378734c951d47b8a34fc249cdc9bbc6248d19802060865"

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
