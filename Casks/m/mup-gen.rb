cask "mup-gen" do
  version "0.2.5"
  sha256 "1922836f4f43ef2eb04a040df5d7e80dec7849eb97dfb198c300844b63e29905"

  url "https://github.com/Melieahs/mup/releases/download/v0.11.0/mup-gen-#{version}-darwin-x64.zip"
  name "mup-gen"
  desc "Manifest generator for the mup package manager"
  homepage "https://github.com/Melieahs/mup"

  livecheck do
    skip "Version is embedded in the mup release asset name"
  end

  depends_on arch: :x86_64
  depends_on macos: :sonoma

  app "mup-gen.app"

  uninstall quit: "dev.melieahs.mup-gen"

  caveats "mup is no longer maintained; this cask keeps the last published build available."
end
