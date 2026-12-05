cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.11.13-stable"
  sha256 arm:   "d41e05d20c79ea5d5170675d92b2141e2a189041b98f1fa6ebe4e14a3e63ee37",
         intel: "871377e383da1205f531fac62ce7c9912c14d9bbf3d5724d881472694e9a312d"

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
