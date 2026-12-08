cask "jennefer-hub" do
  version "1.0.0"
  sha256 "591563ea11f87e38d0ebf7c119fedcd98296f586ba4a4c4e8d7e8ee2d5de162c"

  url "https://releases.jennefer.dev/apps/hub/stable/#{version}/Jennefer_Hub_#{version}_aarch64.dmg"
  name "Jennefer Hub"
  desc "Home of the Jennefer apps: local and cloud AI models, IDE, Studio and more"
  homepage "https://jennefer.dev/"

  livecheck do
    url "https://releases.jennefer.dev/apps/hub/stable/macos-dmg.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Jennefer Hub.app"

  # Yalnız Hub'ın kendi dosyaları; ~/.jennefer diğer Jennefer uygulamalarıyla ortak olduğu için silinmez.
  zap trash: [
    "~/Library/Application Support/com.jennefer.hub",
    "~/Library/Caches/com.jennefer.hub",
    "~/Library/Preferences/com.jennefer.hub.plist",
    "~/Library/Saved Application State/com.jennefer.hub.savedState",
    "~/Library/WebKit/com.jennefer.hub",
  ]
end
