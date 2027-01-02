cask "isyncer" do
  arch arm: "aarch64", intel: "x64"

  version "6.0.0"
  sha256 arm:   "5192161d133e2654bf54fb8e24d4d25cd6daee7808e4314186e5e946cb74017c",
         intel: "17cfe6c3f295b4c9ae3c7a52c9b93672ce806e6c9351d3623e29cfd435c76af9"

  url "https://www.isyncer.de/system/iSyncerV#{version}mac-installer-#{arch}.tgz"
  name "iSyncer"
  desc "Apple Music playlist exporting tool"
  homepage "https://www.isyncer.de/"

  livecheck do
    url "https://www.isyncer.de/en/download"
    regex(/href=.*?iSyncer[._-]?v?(\d+(?:\.\d+)+)[._-]?mac[._-]installer[._-]#{arch}\.t/i)
  end

  depends_on :macos

  pkg "iSyncer-installer-#{arch}-#{version}.pkg"

  uninstall pkgutil: "main.ISyncer.*"
end
