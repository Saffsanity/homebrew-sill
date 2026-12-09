cask "sill" do
  version "0.7.0"
  sha256 "989c49bc63e24732d3bf557405bd9b09201d0079d22f647e4f6798f55b0e09b3"

  url "https://github.com/Saffsanity/sill/releases/download/v#{version}/Sill.dmg"
  name "Sill"
  desc "Streams windows to an iPhone or iPad with touch, Pencil and keyboard control"
  homepage "https://getsill.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sill.app"

  zap trash: [
    "~/Library/Caches/me.saffer.sill.mac",
    "~/Library/Logs/Sill",
    "~/Library/Preferences/me.saffer.sill.mac.plist",
  ]
end
