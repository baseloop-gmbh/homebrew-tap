cask "voxxloop" do
  version "0.9.1"
  sha256 "d5ba7f7f0a9874bdfde7aa09384c804b33648574fa54dc7cf9e62b69b1ec2897"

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
