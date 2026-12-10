cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.15.10-stable"
  sha256 arm:   "8292c77043ec92fe312d74e7cd4d533e333eed308c72a4345ce2a06b2e16402f",
         intel: "610362b70781b2afc8b5e5cf20a251526029fbd449bd2dcbd24e30257552dcf0"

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
