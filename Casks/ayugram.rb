cask "ayugram" do
  version "7.2.9"
  sha256 "b634e44b647d189f656d54e970e95d8afdc8371dd4b4124933732d3b91907a5b"

  url "https://github.com/AyuGram/AyuGramDesktop/releases/download/v#{version}/AyuGram.dmg"
  name "AyuGram"
  desc "Desktop Telegram client with ghost mode and message history"
  homepage "https://github.com/AyuGram/AyuGramDesktop"

  livecheck do
    url :url
    strategy :github_latest
  end
  depends_on :macos
  app "AyuGram.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AyuGram.app"]
  end

  zap trash: [
    "~/Library/Application Support/AyuGram Desktop",
    "~/Library/Caches/com.ayugram.desktop",
    "~/Library/HTTPStorages/com.ayugram.desktop",
    "~/Library/HTTPStorages/com.ayugram.desktop.binarycookies",
    "~/Library/Preferences/com.ayugram.desktop.plist",
    "~/Library/Saved Application State/com.ayugram.desktop.savedState",
    "~/Library/WebKit/com.ayugram.desktop",
  ]
end
