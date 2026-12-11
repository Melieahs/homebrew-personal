cask "notchbox" do
  version "1.1.75"
  sha256 "c4f6005607c0e75f850dfa5a9256a10203d259ab933ba3ebf6c2138d328f3d8d"

  url "https://github.com/Melieahs/homebrew-personal/releases/download/v#{version}/pkg-1.1.75-xklh7v2k22.dmg"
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
