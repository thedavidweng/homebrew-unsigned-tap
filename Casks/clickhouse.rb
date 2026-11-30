cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.6.4-stable"
  sha256 arm:   "15fc83627809cdf8cc184f79a2e28c67d938bc46a863356bdc596f04398ddb0b",
         intel: "8a9c472502d5fa63652e32eeac4ed847a825575d69a7c55297b4bbafef9d16cc"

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
