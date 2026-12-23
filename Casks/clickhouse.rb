cask "clickhouse" do
  arch arm: "-aarch64"

  version "26.12.4.14-stable"
  sha256 arm:   "2ef049fbf07f6899188e8e9a59126513912870341f911ef04bcb9025cdfc675d",
         intel: "6ab1a794e16c7294867b7d5598128202e512cc4b4f45967132d11d900e7a87e6"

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
