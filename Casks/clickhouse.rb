cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.16.15-stable"
  sha256 arm:   "5a2aa0e55fabbe1f9133b5e87cdd6fa3c2184d7e1b77c28e08352d41479a1b92",
         intel: "2ba875359a1d9d6f5d902b2a094ee41ef524c85c2a676c57ccc6f8c852dc22cd"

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
