cask "lina" do
  version "2.1.1"
  sha256 "067b7f64691130afb34c6f8546161e33a52e377ccb0ca5dc61c784bfa58c4be9"

  url "https://github.com/Titi257/lina/releases/download/v#{version}/Lina-#{version}.dmg",
      verified: "github.com/Titi257/lina/"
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
