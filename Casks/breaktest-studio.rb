cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "28dea0c11db0bc019b7e6a455e344c2643cf12e1959588684b3884fb03b471a3",
         intel: "f901b68e8a71422a378d7bf4a93751fb01c764e92d95dacda90b27a975bb3ef9"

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
