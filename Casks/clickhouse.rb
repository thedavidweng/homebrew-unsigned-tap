cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.7.8-stable"
  sha256 arm:   "3a42e96cff225acebf725da0978114ce838924477e5655705eb70ee239f5b8f9",
         intel: "0b4fafcd03d0e57a79b9181bc95cbc6c6b45c5e252f2b5870d9c19d229826ca9"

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
