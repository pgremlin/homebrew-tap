cask "pgremlin" do
  version "0.10.23"
  sha256 "8f305c7a914a752b653033905a1fbc017e6ff0554c015dd8a29e319f54dbf2eb"

  url "https://pgremlin.com/download/PGoblin_#{version}_aarch64.dmg"
  name "PGoblin"
  desc "Desktop app for an agent that drafts fixes for open-source issues"
  homepage "https://pgremlin.com/"

  livecheck do
    url "https://pgremlin.com/download/SHA256SUMS"
    regex(/PGoblin[._-]v?(\d+(?:\.\d+)+)[._-]aarch64\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "PGoblin.app"

  zap trash: [
    "~/Library/Application Support/com.pgremlin.pgoblin",
    "~/Library/Caches/com.pgremlin.pgoblin",
    "~/Library/HTTPStorages/com.pgremlin.pgoblin",
    "~/Library/Logs/PGoblin/desktop.log",
    "~/Library/Preferences/com.pgremlin.pgoblin.plist",
    "~/Library/Saved Application State/com.pgremlin.pgoblin.savedState",
    "~/Library/WebKit/com.pgremlin.pgoblin",
  ]

  caveats <<~EOS
    PGoblin is not yet notarized by Apple, so macOS may ask you to confirm
    the first open. If it blocks the app, open System Settings, then
    Privacy & Security (on macOS 12 and earlier: System Preferences, then
    Security & Privacy), and click Open Anyway next to the message about
    PGoblin.

    The app drives the goblin command line tool, which it does not include.
    Install it with:
      curl -fsSL https://pgremlin.com/install.sh | sh
  EOS
end
