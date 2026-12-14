cask "voxxloop" do
  version "0.10.0"
  sha256 "3b9766a1f5a08ae3a5b78501554cc71c2f13fbdcdc8b90cc39fc7f2dca6197eb"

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
