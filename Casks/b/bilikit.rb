cask "bilikit" do
  version "1.10.2"
  sha256 "f0fb84372f1ac5357fbb9b6cd0eb819eb0ad310bbf356ca6a3135bbe70766a1b"

  url "https://github.com/Melieahs/homebrew-personal/releases/download/v#{version}/pkg-1.10.2-7nwgxx96e5.dmg"
  name "BiliKit"
  desc "Third-party Bilibili client"
  homepage "https://github.com/shiinayane/BiliKit-Mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on macos: :sequoia

  app "BiliKit.app"

  uninstall quit: "com.melieahs.BiliKit.dev"

  caveats <<~EOS
    This build is signed with an Apple Development certificate. If macOS blocks
    the first launch, allow it under System Settings → Privacy & Security.
  EOS
end
