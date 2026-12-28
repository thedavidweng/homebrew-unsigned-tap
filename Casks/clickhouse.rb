cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.10.4-stable"
  sha256 arm:   "d9ea3262a235254bc3604c9143c397e97a96c5d8ee6f7e4ea242b6fb75693bcc",
         intel: "026abda5f63f5e5c448e7b4fb283c06cd0fd87788b3ff8e056a965b926974ab8"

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
