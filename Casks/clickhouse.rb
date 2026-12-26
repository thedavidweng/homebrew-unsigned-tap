cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.8.12-stable"
  sha256 arm:   "d50de026fcb789ff92cadb6a7dfc55b07ffabab25e1097a764f83d3830cfb229",
         intel: "d7c6f77134569d0adfa5515da2a157e7595283471c7c3d0bfd6567bd3801f858"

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
