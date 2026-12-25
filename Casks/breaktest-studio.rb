cask "breaktest-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "6323bb74d1e96ef511d28e5b864d602518d8b96830b4d0670f7d662aaa1d8a6f",
         intel: "9e113a140bb3e1e27afe99a7698c599c5e653c63d7e719113e7f93359cf0c500"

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
