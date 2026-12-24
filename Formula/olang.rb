# Homebrew formula for olang, generated from dist/homebrew/olang.rb.tmpl
# in the olang repo by the release workflow's `homebrew` job (version
# and checksums from the release's SHA256SUMS), and pushed to
# Formula/olang.rb in the ooyeku/homebrew-olang tap. Edit the template,
# never the tap copy; the next release propagates it.
class Olang < Formula
  desc "Dynamically typed functional language with a tiered interpreter/VM/JIT runtime"
  homepage "https://github.com/open-lang/olang"
  license "MIT"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-arm64.tar.gz"
      sha256 "ed7b365b0a7034573f329d20838af181f6f1c41539a134e8be127fa7ce785432"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-x64.tar.gz"
      sha256 "ff48b5e6df28faac420aadc6a8984e93096f9342af31854e627cb2a4d119ff19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-arm64.tar.gz"
      sha256 "5eb222195cd48e6e177f3744b5cd17033ee8c057c5900a8fa513a33e2cd40bdb"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-x64.tar.gz"
      sha256 "3940426d24c4a9cc898d26c97fa2d7ce3b4c6b0ce1e6c97e9244d4bbf68bb1dc"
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
