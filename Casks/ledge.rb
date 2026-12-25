cask "ledge" do
  version "1.3.0"
  sha256 "ae8dee214baf6ce21c61d25d205d050749fe73f8525ce564686a0124a7276705"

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
