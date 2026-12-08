cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.11.14.9-stable"
  sha256 arm:   "97b57dce7c07f8ca8735bfb4ac953317cb9a938e2938ab6154ff45dee6243556",
         intel: "704b24d3dc4e40ff221c273475f5e6533935fa23151305f7d14db25ac486980b"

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
