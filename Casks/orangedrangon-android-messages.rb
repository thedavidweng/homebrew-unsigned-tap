cask "orangedrangon-android-messages" do
  version "7.1.0"
  sha256 "9dba5872d0362300d5beda68513eae59aeca5472390a43b2268dc9dfe775174b"

  url "https://github.com/OrangeDrangon/android-messages-desktop/releases/download/v#{version}/Android-Messages-v#{version}-mac-universal.zip"
  name "Android Messages Desktop"
  desc "Desktop client for Android Messages"
  homepage "https://github.com/OrangeDrangon/android-messages-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Android Messages.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Android Messages.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/android-messages-desktop"
end
