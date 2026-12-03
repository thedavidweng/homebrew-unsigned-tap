cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.8.18-stable"
  sha256 arm:   "cfb248c2cf80cf5a2e5902f5f61c7a5adae73212975ef39aa1338075caffba66",
         intel: "09ee7bdf893654a1b6e4b2044893ed1ec3d79c6c8f1244d723973e5691812ebd"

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
