cask "notadep-smartdock" do
  version "2.1.0"
  sha256 "3aea226f0b26378bf37a3e0e6c312a490701554067d0fc53a4ac03dc5db0a328"

  url "https://github.com/NotAdep/SmartDock/releases/download/v#{version}/SmartDock-#{version}.dmg"
  name "SmartDock"
  desc "Hides the Dock for filled or tiled windows"
  homepage "https://github.com/NotAdep/SmartDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SmartDock.app"

  uninstall quit: "com.notadep.SmartDock"
end
