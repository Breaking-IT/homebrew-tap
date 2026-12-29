class Breaktest < Formula
  desc "Run performance tests written in TypeScript"
  homepage "https://breaktest.io/"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-arm64.tar.gz"
      sha256 "ebacb0a26880b33300671cdd88b5cae1956f8987d2386b9c50be2db29781286d"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-macos-x86_64.tar.gz"
      sha256 "ba808fc68c6ab84631e03608117a09d6ad69094f10944b48d319d081a7fe0c2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-arm64.tar.gz"
      sha256 "40e501b9123cd8eaae88ddcdf132ab1223d30e15ed986cfdd1815f937f177bd8"
    end
    on_intel do
      url "https://github.com/Breaking-IT/breaktest/releases/download/v#{version}/bt-#{version}-linux-x86_64.tar.gz"
      sha256 "b23b30912beeabbc02f296ae3d18aae5a3493ec022cf4c3f99a46e0dfd798065"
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
