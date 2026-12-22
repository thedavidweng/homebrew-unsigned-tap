cask "pktriot" do
  arch arm: "arm64", intel: "intel"

  version "1.3.0"
  sha256 arm:   "a3e8c29a19f04ce1671dae8b63858664a31b8a50d2fb75bba0901720d5d68208",
         intel: "119d44dbda3133ccfad4dafe5b70891f0ade5933bf6c229e079ee8ad7228a78c"

  url "https://download.packetriot.com/macos/pktriot-#{version}.macos.#{arch}.zip"
  name "pktriot"
  desc "Host server applications and static websites"
  homepage "https://packetriot.com/"

  livecheck do
    url "https://packetriot.com/downloads"
    regex(/href=.*?pktriot[._-](\d+(?:\.\d+)+)[._-]macos[._-]?#{arch}\.(?:t|zip)/i)
  end

  depends_on macos: :ventura

  binary "pktriot-#{version}/pktriot"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: "~/.pktriot"
end
