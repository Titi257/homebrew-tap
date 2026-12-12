cask "lina" do
  version "2.2.1"
  sha256 "0079102d2ad948dea8452a471cdfcf7328688a0c9d8655885116957517a71c19"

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
