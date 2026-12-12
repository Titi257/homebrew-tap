cask "lina" do
  version "2.2.3"
  sha256 "38f5afd1280af75ec5780146928e2a6c65a1e45bf5a266e1fe4050cc6277e763"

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
