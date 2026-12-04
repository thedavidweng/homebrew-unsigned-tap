cask "dungeon-crawl-stone-soup-tiles" do
  version "0.35.0"
  sha256 "55f5d405f0e0981e265f17a274196243cb86346a158e81887d86ac02f8a71512"

  url "https://github.com/crawl/crawl/releases/download/#{version}/dcss-#{version}-macos-tiles-universal.zip"
  name "Dungeon Crawl Stone Soup"
  desc "Game of dungeon exploration, combat and magic"
  homepage "https://crawl.develz.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Dungeon Crawl Stone Soup - Tiles.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Dungeon Crawl Stone Soup - Tiles.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Dungeon Crawl Stone Soup",
    "~/Library/Saved Application State/net.sourceforge.crawl-ref.savedState",
  ]
end
