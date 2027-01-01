class Breaktest < Formula
  desc "Run performance tests written in TypeScript"
  homepage "https://breaktest.io/"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-arm64.tar.gz"
      sha256 "55a983ee9bfb525d1e3eaf9f9eb3e88dcc4a2f77f74ce4ed3316d64767f2b22a"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-x86_64.tar.gz"
      sha256 "3bd372ad46c6a397cdba37537e25b08ab1e2c4a9c9d2ec874f3278b3826e0568"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-arm64.tar.gz"
      sha256 "8fbbfc198f5190e1fa55a2640593d0796977e92aceb99ac5ffa322bfe19848d0"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-x86_64.tar.gz"
      sha256 "3c67068ec59d63ad20f2568c93648b121fee66c2e6dfe4238e131fb9568b0394"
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
