cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.1.2964-stable"
  sha256 arm:   "c1f73ae967e47c1d0ae94f8946cc090f883b551af194d53034d41b599e76dc14",
         intel: "70bdd7e1b28fb5633c12911f9b0487f2870ff3e3b232aa1c3a44e92cd2a6f29a"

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
