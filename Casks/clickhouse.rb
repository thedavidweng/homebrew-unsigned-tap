cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.7.10-stable"
  sha256 arm:   "cff921930a31b6926cb923cd5a50530bd50f830174b3bc837d6bd889a5b4de10",
         intel: "3b5c6aa8c58317d87dff3d939f8dc91ad5ea543b27ab78d73cb08980acebca52"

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
