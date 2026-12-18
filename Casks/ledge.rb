cask "ledge" do
  version "0.1.0-beta.33"
  sha256 "fa0d8a3fdc5976c1f20cab2c88be3cb5a57383487c027fb4407887451173ee47"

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
