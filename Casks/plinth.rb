cask "plinth" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "a0143025cde5941a4b8c1369dd39b0d6329f5c86346665eed0bb5fb1d9ae4f05",
         intel: "6992e68c12b4395ff670ddf89f0c297fd13b180bbb9e999fa163ade8a28588b5"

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
