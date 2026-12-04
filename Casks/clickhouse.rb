cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.9.22-stable"
  sha256 arm:   "de204f94c1393f87960a398c9829310b2883b455080fe181665f39095cf53db1",
         intel: "2f6ec2de728a73229d1b6956b48a0af62f3ed6b38157228a2e40f494ddb92159"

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
