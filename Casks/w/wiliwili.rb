cask "wiliwili" do
  version "1.6.0"
  sha256 "79813a05d667eefe847bcb1cc544f110d5776a6f021f47170a4ec142ebb04c74"

  url "https://github.com/xfangfang/wiliwili/releases/download/v#{version}/wiliwili-macOS-IntelChip.dmg"
  name "wiliwili"
  desc "Third-party Bilibili client"
  homepage "https://github.com/xfangfang/wiliwili"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :macos

  app "wiliwili.app"

  uninstall quit: "cn.xfangfang.wiliwili"
end
