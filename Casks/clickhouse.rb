cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.11.7-stable"
  sha256 arm:   "a3c5d3269b8cfa0698394845bc1b7c9022b0e73144f5710f98bf11a9164e2d0a",
         intel: "c605ffb2a3c22435adbcb7349c247e116ddf26e0b463896cbd91e1fc6f2ecd84"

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
