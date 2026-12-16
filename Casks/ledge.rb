cask "ledge" do
  version "0.1.0-beta.29"
  sha256 "a1126cd7c47dadf05334c10c8d99c10a0f2db76b443fa7df262b28798a8153e6"

  url "https://updates.tryledge.app/Ledge-#{version}.dmg"
  name "Ledge"
  desc "Turns the MacBook notch into a file shelf, clipboard history and launcher"
  homepage "https://www.tryledge.app/"

  livecheck do
    url "https://www.tryledge.app/download"
    regex(/Ledge[._-]v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Ledge.app"

  zap trash: [
    "~/Library/Application Support/Ledge",
    "~/Library/Caches/app.ledge.macos",
    "~/Library/HTTPStorages/app.ledge.macos",
    "~/Library/HTTPStorages/app.ledge.macos.binarycookies",
    "~/Library/Preferences/app.ledge.macos.plist",
  ]
end
