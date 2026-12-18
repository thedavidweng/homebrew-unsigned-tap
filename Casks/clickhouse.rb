cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.23.9-stable"
  sha256 arm:   "78661a91bb4f6daaf8f8912648fa46b8ff49547e1b56bf0665c638294c39d94b",
         intel: "1b28e46db591d151ff13495607bcc6c71de61c13abe19c13da7915250868dd40"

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
