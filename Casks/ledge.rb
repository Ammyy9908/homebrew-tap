cask "ledge" do
  version "1.0.2"
  sha256 "d8945ac5ffc40d7826f7b48077746c6341e7d38722d9190ae07aa3ac7f44debe"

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
