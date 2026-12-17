cask "voxxloop" do
  version "0.13.0"
  sha256 "013f795c844011b8de90201e17c2740346183ac94fe996fe6855821d558dddae"

  url "https://github.com/baseloop-gmbh/voxxloop/releases/download/v#{version}/voxxloop-#{version}.dmg"
  name "voxxloop"
  desc "Local dictation with per-app cleanup, on-device or with Claude"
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
