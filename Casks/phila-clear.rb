cask "phila-clear" do
  version "1.2"
  sha256 "8d60d23e29d5d02a4834e6d49a44bec3175627f561601b06fc97cdbfc4e899a2"

  url "https://clear.phila.in.th/downloads/PhilaClear-#{version}.dmg"
  name "Phila Clear"
  desc "Review-first disk cleaner: caches, developer junk, large files and System Data"
  homepage "https://clear.phila.in.th/"

  livecheck do
    url "https://clear.phila.in.th/appcast.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Phila Clear.app"

  zap trash: [
    "~/Library/Caches/th.in.phila.clear",
    "~/Library/HTTPStorages/th.in.phila.clear",
    "~/Library/Preferences/th.in.phila.clear.plist",
    "~/Library/Saved Application State/th.in.phila.clear.savedState",
  ]
end
