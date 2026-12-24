cask "glyo" do
  version "1.0.5"
  sha256 "1bdb3c58fd061e5b0313a3c9960cf1052ced28bf588027091f9139feae542b34"

  url "https://github.com/ForeignerfromJupiter/glyo/releases/download/v#{version}/Glyo-#{version}.dmg"
  name "Glyo"
  desc "Makes any mouse scroll and behave natively, and unlocks Logitech features"
  homepage "https://github.com/ForeignerfromJupiter/glyo"

  livecheck do
    url "https://foreignerfromjupiter.github.io/glyo/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Glyo.app"

  uninstall quit: "io.github.foreignerfromjupiter.Glyo"

  zap trash: [
    "~/Library/Application Support/Glyo",
    "~/Library/Caches/io.github.foreignerfromjupiter.Glyo",
    "~/Library/HTTPStorages/io.github.foreignerfromjupiter.Glyo",
    "~/Library/Preferences/io.github.foreignerfromjupiter.Glyo.plist",
  ]
end
