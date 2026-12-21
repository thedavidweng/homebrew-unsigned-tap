cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.2.9-stable"
  sha256 arm:   "f69ad33d3a2e47c0593be97abe61746345cb14bff5cd1810b2103d2811cd5677",
         intel: "cbcbb235d1b4bb60dd3f24b8e44e38535a850129df898e7eef781627055ba6f9"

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
