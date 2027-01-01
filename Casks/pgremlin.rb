cask "pgremlin" do
  version "0.12.6"
  sha256 "19f236a7775df72b2940042ff2c24418461751f0e29806e4cda55eb92b0a9cc3"

  url "https://pgremlin.com/download/pgremlin_#{version}_aarch64.dmg"
  name "pgremlin"
  desc "Desktop app for an agent that drafts fixes for open-source issues"
  homepage "https://pgremlin.com/"

  livecheck do
    url "https://pgremlin.com/download/SHA256SUMS"
    regex(/(?:pgremlin|PGoblin)[._-]v?(\d+(?:\.\d+)+)[._-]aarch64\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "pgremlin.app"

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
    pgremlin is not yet notarized by Apple, so macOS may ask you to confirm
    the first open. If it blocks the app, open System Settings, then
    Privacy & Security (on macOS 12 and earlier: System Preferences, then
    Security & Privacy), and click Open Anyway next to the message about
    pgremlin.

    The app drives the pgremlin command line tool, which it does not include.
    Install it with:
      curl -fsSL https://pgremlin.com/install.sh | sh
  EOS
end
