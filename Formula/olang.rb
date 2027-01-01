# Homebrew formula for olang, generated from dist/homebrew/olang.rb.tmpl
# in the olang repo by `tools/release-mac.sh homebrew` (version and
# checksums from the release's SHA256SUMS), and pushed to
# Formula/olang.rb in the ooyeku/homebrew-olang tap. Edit the template,
# never the tap copy; the next release propagates it.
class Olang < Formula
  desc "Dynamically typed functional language with a tiered interpreter/VM/JIT runtime"
  homepage "https://github.com/open-lang/olang"
  license "MIT"
  version "1.3.0"

  on_macos do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-arm64.tar.gz"
      sha256 "3dbe1d4008736e779b2287ca2df7ef4570855c0c88b6281c433146452f7d0f25"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-x64.tar.gz"
      sha256 "58a891e5d641de1f0aada30a1aac2e034334a61809265890c52032071164e9e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-arm64.tar.gz"
      sha256 "b05fa136afff3838d234439765d35c459c3cd1ea1a50be787d3e8e013b135300"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-x64.tar.gz"
      sha256 "34b1989988a259426f557d802bdc100471bab0c83699fdff8597ed543a8e9393"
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
