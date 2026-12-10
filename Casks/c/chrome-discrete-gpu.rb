cask "chrome-discrete-gpu" do
  version "158.0.8127.108"
  sha256 "c85fff85c82c044841093d1a48cf9d653fbfd802ddbb409da78475a0f49a3edf"

  url "https://github.com/Melieahs/homebrew-personal/releases/download/v#{version}/Chrome-#{version}-discrete-gpu.zip"
  name "Google Chrome (discrete GPU)"
  desc "Google Chrome repacked to force discrete-GPU rendering"
  homepage "https://www.google.com/chrome/"

  livecheck do
    skip "Version is pinned to the repacked artifact"
  end

  depends_on arch: :x86_64
  depends_on macos: :ventura

  app "Google Chrome.app"

  uninstall quit: "com.google.Chrome"

  caveats <<~EOS
    This cask replaces /Applications/Google Chrome.app with a repacked build
    that launches with --force_high_performance_gpu and disables background
    mode. If Chrome is already installed, add --force:

      brew install --cask --force chrome-discrete-gpu

    The repacked app is ad-hoc signed and keeps the com.google.Chrome bundle
    identifier, so it shares the existing Chrome profile. Automatic updates
    are disabled; to go back to the upstream build:

      brew uninstall --cask chrome-discrete-gpu
      brew install --cask google-chrome
  EOS
end
