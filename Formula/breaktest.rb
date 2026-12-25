class Breaktest < Formula
  desc "Run performance tests written in TypeScript"
  homepage "https://breaktest.io/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-arm64.tar.gz"
      sha256 "7bd9548904396ecf19781b44792b40b75978b1b6c16be50f3f689a29d3a9a02e"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-x86_64.tar.gz"
      sha256 "3eb117aca8b52dd7831e51809c804dc31648a6ae7c1eaa9f6e4c9fb65924a840"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-arm64.tar.gz"
      sha256 "210cf9a4d6a90c6b1b38d4ffb08e91b6b61313a08d484bc1fd820968dfb3b7b8"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-x86_64.tar.gz"
      sha256 "d0100a1f183d97f0ca3c312f4f023efaaa33fe84829a88116bde33000c9041dd"
    end
  end

  def install
    libexec.install "bt", "runtime", "licenses", "LICENSE.txt"
    bin.install_symlink libexec/"bt"
  end

  test do
    assert_path_exists libexec/"runtime"
    assert_equal "bt #{version}", shell_output("#{bin}/bt --version").strip
    # Status returns 1 when optional Chromium has not been downloaded.
    status = JSON.parse(shell_output("#{bin}/bt browser status --no-probe --format json || test $? -eq 1"))
    assert_equal "bundled", status.dig("node", "source")
    assert_equal "bundled", status.dig("package", "source")
  end
end
