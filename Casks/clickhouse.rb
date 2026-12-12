cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.18.10-stable"
  sha256 arm:   "78052c2dd8d7cc847c1ac2101b4be8a110b36909b04160c55e4204c66a04c69e",
         intel: "a0197adb264a011be1e790acbc616d890914473996f2543091b934228f1547a9"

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
