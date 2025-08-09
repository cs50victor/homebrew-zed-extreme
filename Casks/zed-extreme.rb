cask "zed-extreme" do
  version :latest
  sha256 :no_check

  url "https://github.com/cs50victor/zed-extreme/releases/download/nightly/Zed-Extreme.dmg"
  name "Zed Extreme"
  desc "Personal fork of Zed, don't use"
  homepage "https://github.com/cs50victor/zed-extreme"

  auto_updates false
  depends_on macos: ">= :catalina"

  app "Zed Extreme.app"
  binary "#{appdir}/Zed Extreme.app/Contents/MacOS/cli", target: "zed-extreme"

  zap trash: [
    "~/.config/Zed",
    "~/Library/Application Support/Zed",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.zed.zed-extreme.sfl*",
    "~/Library/Caches/dev.zed.Zed",
    "~/Library/Logs/Zed",
    "~/Library/Preferences/dev.zed.Zed.plist",
    "~/Library/Saved Application State/dev.zed.Zed.savedState",
  ]
end