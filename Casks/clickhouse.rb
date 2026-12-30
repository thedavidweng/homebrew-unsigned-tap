cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.12.6-stable"
  sha256 arm:   "cf8933881a571a086788bd2b8647feb495dcbee1f00bde2f4792a91ad4572cb2",
         intel: "f51eb4ada4052197027c60abad1c7df5c46c210a6c292ba1ec2ff39f80c084a8"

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
