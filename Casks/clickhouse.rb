cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.24.18-stable"
  sha256 arm:   "8d863581c48ac4b352847cc4e9c7a52d5474f328949dd7e2442960e3d4c1d747",
         intel: "6fbe4fb436d7ac9f438356aebd63e6f44cf96873de2ea3cb40383f32151b7f76"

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
