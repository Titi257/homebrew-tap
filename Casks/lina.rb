cask "lina" do
  version "2.3.2"
  sha256 "0cc66479e0c85b0be99451bd9a7fc7d2cd9825d770776ee88fdfeeb771e9def8"

  url "https://github.com/Titi257/lina/releases/download/v#{version}/Lina-#{version}.dmg"
  name "Lina"
  desc "Native SIP softphone"
  homepage "https://lina-softphone.com/"

  livecheck do
    url "https://raw.githubusercontent.com/Titi257/lina/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lina.app"

  zap trash: "~/Library/Containers/com.kevboileux.lina"
end
