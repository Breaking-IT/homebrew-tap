cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "@VERSION@"
  sha256 arm:   "@pkg-arm64@",
         intel: "@pkg-x86_64@"

  url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/BreakTest-#{version}-macos-#{arch}.pkg",
      verified: "github.com/Breaking-IT/breaktest/"
  name "BreakTest Studio"
  desc "Performance testing editor and command-line tools"
  homepage "https://breaktest.io/"

  depends_on macos: ">= :ventura"

  pkg "BreakTest-#{version}-macos-#{arch}.pkg"

  uninstall quit:   "io.breaktest.studio",
            script: {
              executable: "/Applications/BreakTest Studio.app/Contents/Resources/uninstall.sh",
              sudo:       true,
            }
end
