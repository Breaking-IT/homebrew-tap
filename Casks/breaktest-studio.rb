cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.8"
  sha256 arm:   "8f0355d1b98465930574167b31ba62f8595279c4b2e7cc5b4f1cfb4ea73444f1",
         intel: "0c3393128086fd3423833a3550c4fe744c67cc0d1ec4f2da5b552ae22d2fd85c"

  url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/BreakTest-#{version}-macos-#{arch}.pkg"
  name "BreakTest Studio"
  desc "Performance testing editor and command-line tools"
  homepage "https://breaktest.io/"

  depends_on macos: :ventura

  pkg "BreakTest-#{version}-macos-#{arch}.pkg"

  uninstall quit:   "io.breaktest.studio",
            script: {
              executable: "/Applications/BreakTest Studio.app/Contents/Resources/uninstall.sh",
              sudo:       true,
            }
end
