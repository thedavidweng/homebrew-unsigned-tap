cask "dungeon-crawl-stone-soup-console" do
  version "0.35.0"
  sha256 "c03334159a62211ae9366d31a8c6eae1a9f18293f195a9f393f39cd3f069a856"

  url "https://github.com/crawl/crawl/releases/download/#{version}/dcss-#{version}-macos-console-universal.zip"
  name "Dungeon Crawl Stone Soup"
  desc "Game of dungeon exploration, combat and magic"
  homepage "https://crawl.develz.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Dungeon Crawl Stone Soup - Console.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Dungeon Crawl Stone Soup - Console.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Dungeon Crawl Stone Soup"
end
