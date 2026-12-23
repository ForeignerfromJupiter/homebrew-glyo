cask "glyo" do
  version "1.0.3"
  sha256 "b68100abad78e2c6d68bf82aaa2cc8b5b2aa3c968503e0874a1c1823d02305a1"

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
