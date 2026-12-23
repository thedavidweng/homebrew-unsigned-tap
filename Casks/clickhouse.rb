cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.5.12-stable"
  sha256 arm:   "5010b3227683ebde2a236c59975479bca36c1232759a73a85c66c0b6bf95b174",
         intel: "c96e94f5be7d5036009c9748510843d4d43794fd686858cf546dfab3ff5f9a68"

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
