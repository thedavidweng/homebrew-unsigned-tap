cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.13.5-stable"
  sha256 arm:   "cfbb307d4f1883a91f155d2db972f3a9b99e80bb9a6b0530a3b9d49b3d26e51e",
         intel: "3bbc20e4eebef64e627d092eafff975c95798e25e50192f3acc18fee5ec47e28"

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
