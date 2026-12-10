cask "notchbox" do
  version "1.1.75"
  sha256 "b69f91b0e1746e0e44bd908cb0fec9a1589d6649f5201e469addc601ff8c14cc"

  url "https://github.com/Melieahs/homebrew-personal/releases/download/v#{version}/NotchBox-#{version}.dmg"
  name "NotchBox"
  desc "Notch utility showing music, calendar, reminders and a camera mirror"
  homepage "https://macked.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "NotchBox.app"

  uninstall quit: "com.tinfine.NotchBox"

  caveats <<~EOS
    NotchBox is a repacked, unsigned build. If macOS blocks the first launch,
    allow it under System Settings → Privacy & Security.
  EOS
end
