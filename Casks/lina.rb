cask "lina" do
  version "2.3.16"
  sha256 "e2b4d8eddcf80685dd5e2c1eacda6d2286ca897aae880cb081b8734e33e40aa2"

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
