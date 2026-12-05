cask "mernyx" do
  version "1.0.3"
  sha256 "cb2750b51d55faa09dbfe57b5e8dbe78e67f94d7f2e24b181e45697f239b813a"

  url "https://releases.mernyx.com/Mernyx-#{version}.dmg"
  name "Mernyx"
  desc "Native Mermaid editor for diagramming (permission test)"
  homepage "https://mernyx.com/"

  livecheck do
    url "https://mernyx.com/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Mernyx.app"

  uninstall quit: "com.mernyx.app"

  zap trash: [
    "~/Library/Caches/com.mernyx.app",
    "~/Library/Containers/com.mernyx.app",
    "~/Library/Preferences/com.mernyx.app.plist",
    "~/Library/Saved Application State/com.mernyx.app.savedState",
  ]

  caveats <<~EOS
    This installs the standalone (direct) build, which uses a licence key
    instead of the Mac App Store receipt.

    Mernyx uses the same bundle identifier as the App Store edition, so only
    one copy can be installed at a time — installing one replaces the other.
    Store purchases do not carry over to this build, and App Store receipts
    are not read by it.
  EOS
end
