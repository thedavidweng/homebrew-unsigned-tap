cask "quakespasm" do
  version "0.97.1"
  sha256 "ff16db6425d2b8210e8749f7cb2f1b40dc63ea14ed68635f8bb2f03f40811c23"

  url "https://downloads.sourceforge.net/quakespasm/Mac/QuakeSpasm-#{version}-osx-SDL2.zip"
  name "QuakeSpasm"
  desc "Engine for iD software's Quake"
  homepage "https://quakespasm.sourceforge.net/"

  livecheck do
    url "https://sourceforge.net/projects/quakespasm/rss?path=/Mac"
  end

  depends_on :macos

  suite "QuakeSpasm"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{staged_path}}"]
    # There is no sub-folder; the root *is* the folder
    move_contents ".", "QuakeSpasm"
  end

  caveats <<~EOS
    To complete the installation of #{token}, you will have to copy the files
    'pak0.pak' and 'pak1.pak' from your Quake 1 installation support directory
    into #{appdir}/QuakeSpasm/id1/
  EOS
end
