cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.9.19-stable"
  sha256 arm:   "698ecf01ed9cf26cf3a8ed14a3a0a9894849d165247de2609f7103b86190eca7",
         intel: "295fec384920f0dc061cbe8837cf10988d2358346324c89e90a5cd6c6e3064ef"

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
