class Breaktest < Formula
  desc "Run performance tests written in TypeScript"
  homepage "https://breaktest.io/"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-arm64.tar.gz"
      sha256 "7071c70530952442de405560eef850091fd9ae9792729224916ea9b77e450704"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-x86_64.tar.gz"
      sha256 "15ae0090af196094b71e187ea54f505140daa8a0030289552f454869f31d0ad8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-arm64.tar.gz"
      sha256 "4b71e6a65267ff98fcbcc8ba1eede3dc13ab6e239a1d52532fe378ccac9b2d1a"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-x86_64.tar.gz"
      sha256 "aaff15f750c77f090d66b0ff3c0b1d54132f5cc7fe08a0df734a2463aa7a3203"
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
