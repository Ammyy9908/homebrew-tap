cask "ledge" do
  version "0.1.0-beta.25"
  sha256 "275b5d64b456786dcf5e3163a5dac5a6a26e32dae1a890a14c9470da8da9401d"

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
