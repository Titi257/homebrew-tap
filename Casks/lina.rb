cask "lina" do
  version "2.9.3"
  sha256 "d9ea2ab463a9cc6460bd40aa8dfb3c4ba1ac08da59e22d979bf15c38fa961dc3"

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
