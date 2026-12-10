cask "ghostty-tb" do
  version "1.4.1-touchbar"
  sha256 "42482b4bf1d08ebe0a2ea10b0509f54689dbf7639b12cd86c744ef862ee028aa"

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
