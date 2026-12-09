cask "isyncer" do
  arch arm: "aarch64", intel: "x64"

  version "5.1.0"
  sha256 arm:   "4f4699e4b616e84bef71c81030915798726997b9100694da932713aca1655a59",
         intel: "ec9ac3d53ed7aae6fa0a11d85a7c49753a07a6482488fb14bf7203b74c015354"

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
