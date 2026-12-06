cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.12.3-stable"
  sha256 arm:   "860b4975771e26e580db11e346f2c5032c01bd5c47d41d0e669793296e00f881",
         intel: "bca9ad49c978716d0a01a569c250a7f3444b2bf10856455a48681fdcbe220254"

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
