cask "parcel" do
  version "0.1.7"
  sha256 "3e74543074ada7e358b914b273ce2f197c30bf1ab892862d357b61939f6c6e08"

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
