cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.20.21-stable"
  sha256 arm:   "4311f8875b260cbcc5290f54f55354e601fe8c8cdad013aa0a3738e5edc0fb70",
         intel: "75d600fcf0f6015d4a4a842255238a1b3d968ba5a042377075d39301f7a5ab3b"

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
