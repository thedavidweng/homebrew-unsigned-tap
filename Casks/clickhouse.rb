cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.25.11-stable"
  sha256 arm:   "375f62a176127fff983e867c119944c0bc38164b484c2f11be8b7fc0de7a1c9c",
         intel: "15dcc7591de62735dc0c1b9a03d8378948a009dbdf18aa2c78857cbdbc8ad002"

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
