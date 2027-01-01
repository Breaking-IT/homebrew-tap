cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "7758eefc1db181ce7673e100e3d52642eaa04a5de1f9d022a64b117b1a715a84",
         intel: "c56536b05fe43670abb6a52213c63ea31a604252570d8ebb1aa7701259f84009"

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
