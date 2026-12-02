cask "plinth" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "d458c4727190eec79704eb06603679a4ea9bcc150542343f1a765e31f67b3e82",
         intel: "38155824aaf443f10b1bae0c1ed675c5565c5e33ce131ca024b6b04645f78e53"

  url "https://github.com/christufur/plinth/releases/download/v#{version}/plinth_#{version}_#{arch}.dmg"
  name "plinth"
  desc "Local music player with YouTube downloads"
  homepage "https://github.com/christufur/plinth"

  app "plinth.app"

  # The app is not signed, so remove the quarantine flag that makes Gatekeeper say it is damaged.
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/plinth.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.cmeraz.plinth",
    "~/Library/Caches/com.cmeraz.plinth",
    "~/Library/WebKit/com.cmeraz.plinth",
  ]
end
