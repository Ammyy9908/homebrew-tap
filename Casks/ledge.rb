cask "ledge" do
    version "0.1.0-beta.23"
    sha256 "e704fcc78a038f239825c9a52fe37d32891e40fd0ca045bf3ab45736e8d05258"
  
    url "https://updates.tryledge.app/Ledge-#{version}.dmg"
    name "Ledge"
    desc "Turns the MacBook notch into a file shelf, clipboard history and launcher"
    homepage "https://www.tryledge.app/"
  
    livecheck do
      url "https://www.tryledge.app/download"
      regex(/Ledge[._-]v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)\.dmg/i)
    end
  
    # Keep this line only if Ledge updates itself (Sparkle or similar).
    auto_updates true
    depends_on macos: ">= :sonoma"
  
    app "Ledge.app"
  
    # Replace com.example.ledge with Ledge's real bundle identifier.
    zap trash: [
      "~/Library/Application Support/Ledge",
      "~/Library/Caches/app.ledge.macos",
      "~/Library/Preferences/com.example.ledge.plist",
    ]
  end