cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.3.7-stable"
  sha256 arm:   "232432fd8d895a95826680c1921c8d379265a5026ac897ec4259ac20a9127808",
         intel: "db8e78f51c06e60e557c05c55472608c39d38623dbe3274eeafafd79772ebe3f"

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
