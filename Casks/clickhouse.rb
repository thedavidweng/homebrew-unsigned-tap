cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.15.4-stable"
  sha256 arm:   "dd186ced2d145a9497e2805894278fbdca88a4fc103325b3881f9b21f6764274",
         intel: "17e7ecba74c237913196d82c23f98dbc0325f1a9980e2f8d9b6e111424c80ab4"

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
