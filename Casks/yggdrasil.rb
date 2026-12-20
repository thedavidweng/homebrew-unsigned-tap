cask "yggdrasil" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.16"
  sha256 arm:   "e9bc2c0f2c779a5a068f62876ce621e0152b8880b829446ac3de71526793749b",
         intel: "4ffbf88d3ae5f98652d1eefbbcd41b081f02bed341251cbb2948d60ef1e8ddb0"

  url "https://github.com/yggdrasil-network/yggdrasil-go/releases/download/v#{version}/yggdrasil-#{version}-macos-#{arch}.pkg"
  name "Yggdrasil"
  desc "End-to-end encrypted IPv6 networking to connect worlds"
  homepage "https://github.com/yggdrasil-network/yggdrasil-go"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "yggdrasil-#{version}-macos-#{arch}.pkg"

  uninstall launchctl: "yggdrasil",
            pkgutil:   "io.github.yggdrasil-network.pkg"

  zap delete: [
    "/etc/yggdrasil.conf",
    "/Library/Preferences/Yggdrasil",
  ]
end
