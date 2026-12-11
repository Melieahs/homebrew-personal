cask "ghostty-tb" do
  version "1.4.1-touchbar"
  sha256 "3f59be8c510ad2df50389893f4518719d62af7504fdcc6740b2051b0bd5e9bc4"

  url "https://github.com/Melieahs/ghostty/releases/download/v#{version}/Ghostty-#{version}-macos-x86_64.zip"
  name "Ghostty (Touch Bar build)"
  desc "Terminal emulator with Touch Bar support (personal build)"
  homepage "https://github.com/Melieahs/ghostty"

  livecheck do
    skip "Tag is a custom Touch Bar build"
  end

  conflicts_with cask: "ghostty"
  depends_on macos: :ventura

  app "Ghostty.app"

  uninstall quit: "com.mitchellh.ghostty.touchbar"
end
