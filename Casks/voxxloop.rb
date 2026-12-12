# Template for the cask in the Homebrew tap; scripts/release.sh fills in version and
# checksum. Install: brew install baseloop-gmbh/tap/voxxloop
cask "voxxloop" do
  version "0.9.0"
  sha256 "e125f7c3fd5afba7919aedb302e3adb02d264fa12c4c23e352ae8b7548a98755"

  url "https://github.com/baseloop-gmbh/voxxloop/releases/download/v#{version}/voxxloop-#{version}.dmg"
  name "voxxloop"
  desc "Local dictation with per-app cleanup by Claude"
  homepage "https://github.com/baseloop-gmbh/voxxloop"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Sparkle updates the app itself.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "voxxloop.app"

  zap trash: [
    "~/Library/Application Support/voxxloop",
    "~/Library/Caches/de.baseloop.voxxloop",
    "~/Library/HTTPStorages/de.baseloop.voxxloop",
    "~/Library/Preferences/de.baseloop.voxxloop.plist",
  ]
end
