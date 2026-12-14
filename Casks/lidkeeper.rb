cask "lidkeeper" do
  version "1.0.1"
  sha256 "64bcfab38260df4ea329fc78a0d024debafb9861cfff0a96c02afcf4c912b0aa"

  url "https://github.com/hufuman/LidKeeper/releases/download/v#{version}/LidKeeper-#{version}.zip"
  name "LidKeeper"
  desc "Keeps the Mac awake with the lid closed so AI agents keep running"
  homepage "https://dotapps.dev/en/lidkeeper/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "LidKeeper.app"

  uninstall quit:   "com.dot.lidkeeper",
            delete: "/etc/sudoers.d/lidkeeper"

  zap trash: "~/Library/Preferences/com.dot.lidkeeper.plist"
end
