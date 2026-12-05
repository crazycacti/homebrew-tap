cask "parcel" do
  version "0.1.8"
  sha256 "45833f202e98a1faf03153826b053fa9d0d4331c31b6d818c21e32a900d63b90"

  url "https://github.com/crazycacti/parcel-for-mac/releases/download/v#{version}/Parcel-#{version}.dmg"
  name "Parcel"
  desc "Menu bar app that lists and installs Homebrew, App Store, system and app updates"
  homepage "https://github.com/crazycacti/parcel-for-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Parcel.app"

  uninstall quit: "com.gosynrgy.parcel"

  zap trash: [
    "~/Library/Application Support/com.gosynrgy.parcel",
    "~/Library/Caches/com.gosynrgy.parcel",
    "~/Library/HTTPStorages/com.gosynrgy.parcel",
    "~/Library/Preferences/com.gosynrgy.parcel.plist",
  ]
end
