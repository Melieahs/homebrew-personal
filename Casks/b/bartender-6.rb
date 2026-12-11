cask "bartender-6" do
  version "6.6.2"
  sha256 "c9890f58000a329afc12ea502f4a84dec6ca20c787d129eb5e4946b888bbe70b"

  url "https://github.com/Melieahs/homebrew-personal/releases/download/v#{version}/pkg-6.6.2-su8xaqzfw8.dmg"
  name "Bartender 6"
  desc "Menu bar icon organiser"
  homepage "https://www.macbartender.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Bartender 6.app"

  uninstall quit: "com.surteesstudios.Bartender"
end
