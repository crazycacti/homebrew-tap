cask "parcel" do
  version "0.1.5"
  sha256 "e634c21720b5716eac102cd1c319b72e62dc572fad512c3cb08d735059c24e71"

  url "https://github.com/crazycacti/parcel-releases/releases/download/v#{version}/Parcel-#{version}.dmg"
  name "Parcel"
  desc "Menu bar app that lists and installs Homebrew, App Store, system and app updates"
  homepage "https://github.com/crazycacti/parcel-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Parcel.app"

  uninstall quit: "com.gosynrgy.parcel"

  zap trash: [
    "~/Library/Application Support/com.gosynrgy.parcel",
    "~/Library/Caches/com.gosynrgy.parcel",
    "~/Library/Preferences/com.gosynrgy.parcel.plist",
  ]
end
