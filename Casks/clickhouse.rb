cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.10.7-stable"
  sha256 arm:   "b04d20de9dc2cf21401a2ecdf4123efa3ccbc24ca4945face6a51f877ecc5764",
         intel: "e830bde49c40c58ae4f04588dee847debb8b49b38be51d83720756266e4bbd1d"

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
