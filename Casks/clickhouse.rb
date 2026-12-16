cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.22.26-stable"
  sha256 arm:   "6fb01f0557f321d022d749ebd9ffd14875b6ccca9d7a5f368a4c6888e56e8f2f",
         intel: "9b2049edcd78c379e049bf216424805a5507271bfed945b58097e395bccfb079"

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
