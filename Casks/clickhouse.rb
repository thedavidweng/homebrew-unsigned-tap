cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.6.9-stable"
  sha256 arm:   "50f1f114d2baf992b9080021426a992d74dbd16cc6ce54882c73e0406f9ff06c",
         intel: "94791c4f93507f03855fe272eb9a13514ff254ed33ff5a07687464e1ac1aa9a8"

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
