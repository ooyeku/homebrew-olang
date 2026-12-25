# Homebrew formula for olang, generated from dist/homebrew/olang.rb.tmpl
# in the olang repo by `tools/release-mac.sh homebrew` (version and
# checksums from the release's SHA256SUMS), and pushed to
# Formula/olang.rb in the ooyeku/homebrew-olang tap. Edit the template,
# never the tap copy; the next release propagates it.
class Olang < Formula
  desc "Dynamically typed functional language with a tiered interpreter/VM/JIT runtime"
  homepage "https://github.com/open-lang/olang"
  license "MIT"
  version "1.2.1"

  on_macos do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-arm64.tar.gz"
      sha256 "6cc5ef711c66862bf32edce0a63225a3b9ad9e717337dd3e92d746272af6b541"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-x64.tar.gz"
      sha256 "803f6d110c6659a72c2c25228a1430913377814a325791e946a98b4c479223ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-arm64.tar.gz"
      sha256 "16a27d15ff79394a867bd654826284f889e7f5debb43ef40610ba44fa0efa322"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-x64.tar.gz"
      sha256 "113ce523c1c58af94d1b29d329ae148161748ccfd6ff696f69e6c07d4e0e8c56"
    end
  end

  def install
    bin.install "olang", "otc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/olang --version")
    assert_match version.to_s, shell_output("#{bin}/otc --version")
  end
end
