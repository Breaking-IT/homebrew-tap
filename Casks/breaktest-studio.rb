cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.7"
  sha256 arm:   "fdc12c6e6e6c45442b2fe7e32a0c05cb835014f19d2612d27e7940609e70ce5a",
         intel: "b074f3ca0c41d5f82f47d990ace22c2633e8ddce76bbc22f4cf3b96f87c34b66"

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
