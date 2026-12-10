cask "feschber-lan-mouse" do
  version "0.11.0"
  sha256 "d24c38ccf50061ab710826003c19d10e1243415ffa18f421d4498b2b858c8b64"

  url "https://github.com/feschber/lan-mouse/releases/download/v#{version}/lan-mouse-macos-intel.zip"
  name "Lan Mouse"
  desc "Mouse and keyboard sharing over the LAN"
  homepage "https://github.com/feschber/lan-mouse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :macos

  app "Lan Mouse.app"

  uninstall quit: "de.feschber.LanMouse"
end
