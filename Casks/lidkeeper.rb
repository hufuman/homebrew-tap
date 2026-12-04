cask "lidkeeper" do
  version "1.0"
  sha256 "a4c0e452a8240f2b843374c1a7509a0af91a753c183da57f1eb6a9b14893ae25"

  url "https://github.com/hufuman/LidKeeper/releases/download/v#{version}/LidKeeper-#{version}.zip"
  name "LidKeeper"
  desc "Keep your MacBook awake with the lid closed, with overheat protection"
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

  caveats <<~EOS
    LidKeeper is ad-hoc signed, not notarized. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/LidKeeper.app"
  EOS
end
