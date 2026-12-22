cask "pixelorama" do
  version "1.2.5"
  sha256 "6273d571f03d9c05c0e8dc752ca8cd7cae24d2ab15ee6120d30e7670ca857b4c"

  url "https://github.com/Orama-Interactive/Pixelorama/releases/download/v#{version}/Pixelorama-Mac.dmg"
  name "Pixelorama"
  desc "2D sprite editor made with the Godot Engine"
  homepage "https://orama-interactive.itch.io/pixelorama"

  depends_on :macos

  app "Pixelorama.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-rd", "com.apple.quarantine", "{{appdir}}/Pixelorama.app"],
        must_succeed: false
  end

  uninstall quit: "com.orama-interactive.pixelorama"

  zap trash: "~/Library/Saved Application State/com.orama_interactive.pixelorama.savedState"
end
