cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "ce6ba2e5d04776553b4c5007cceea2db998bc025ade93f9e3ca1353ed6bc91b3",
         intel: "1ce051ba65449c9b80069403aabf59bcf189c708b07bd22efc5efa875c8a4698"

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
