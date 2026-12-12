cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.17.11-stable"
  sha256 arm:   "ae4db8441ac138dde17346b651912c5ddaadfc938b00511ab19120a3045fb621",
         intel: "c85fbf14e35836a5cd3e068acc925ed47cc4103e22644e5b6c5946dd29ab8ac2"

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
