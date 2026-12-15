cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.21.36-stable"
  sha256 arm:   "e97880131928059da55ae84f0c270f705f473a39b82e8aa6781e92e64c3ad18c",
         intel: "03c6ae0b3490e3e5ab4a4b94b423add95230c0917d1f5ea6f415279f98bd09a9"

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
