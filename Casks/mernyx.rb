cask "mernyx" do
  version "1.0.4"

  on_arm do
    sha256 "8f349be5bffff7306dfaf3d7805420b0b37855ff572b3be38fd6e1d7532078ee"

    url "https://releases.mernyx.com/Mernyx-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "e1255c07a65ffbaad6f603d90854f0d95b1a9f7e855fd0feef84dadb453d4fb3"

    url "https://releases.mernyx.com/Mernyx-#{version}.dmg"
  end

  name "Mernyx"
  desc "Native Mermaid editor for diagramming"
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
