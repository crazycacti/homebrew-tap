cask "parcel" do
  version "0.1.6"
  sha256 "a986e76a585a845ec959d639f4d9e2d27e6bf0c0e47c7611699cfec676766e32"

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
