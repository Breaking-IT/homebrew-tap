class Breaktest < Formula
  desc "Run performance tests written in TypeScript"
  homepage "https://breaktest.io/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-arm64.tar.gz"
      sha256 "accd3b79057ba95c660aaacb7af772bdca4dea544f2437e6a2fdbf926b18bc83"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-x86_64.tar.gz"
      sha256 "7209bab28817954d29c34ad64296dfc3724d373b6c5091a0cb87e183b69a3c69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-arm64.tar.gz"
      sha256 "01ba4787c7acef55362c904228d1f89141387cbb618fcc1cc071ff14b0391138"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-x86_64.tar.gz"
      sha256 "a8701706c9417fc908dab4831d3ae1a96fb4ba62f51029a74e9f35deead83008"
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
