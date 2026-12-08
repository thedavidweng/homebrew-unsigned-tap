cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.13.2-stable"
  sha256 arm:   "9a6feafeeec40c5c171cd1ab580fc374b6a24737f52190462e20e601405087b4",
         intel: "954a2f516400f80b5ed2629e673e3664226ae5ba4204b312ba811ebed8b029d1"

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
