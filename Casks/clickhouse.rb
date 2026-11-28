cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.5.8-stable"
  sha256 arm:   "80e4d0d52773d582e45dc970dc5595f1d0dea3e0d6c2862d0054636bf57f74a7",
         intel: "5b089929866c055f1c2ee718b8de02eeb74bec48f6b2a50e22eaaabcbf5eb68b"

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
