# Homebrew formula for olang, generated from dist/homebrew/olang.rb.tmpl
# in the olang repo by the release workflow's `homebrew` job (version
# and checksums from the release's SHA256SUMS), and pushed to
# Formula/olang.rb in the ooyeku/homebrew-olang tap. Edit the template,
# never the tap copy; the next release propagates it.
class Olang < Formula
  desc "Dynamically typed functional language with a tiered interpreter/VM/JIT runtime"
  homepage "https://github.com/ooyeku/olang"
  license "MIT"
  version "1.1.3"

  on_macos do
    on_arm do
      url "https://github.com/ooyeku/olang/releases/download/v#{version}/olang-#{version}-macos-arm64.tar.gz"
      sha256 "33cce08d689692d5771f7a12cdfaaf2e3a1568af5d8260d96c3faec01e489884"
    end
    on_intel do
      url "https://github.com/ooyeku/olang/releases/download/v#{version}/olang-#{version}-macos-x64.tar.gz"
      sha256 "bec76dafd2855f89930f3a5794069ebdb082a6d3790b5980e66ea938be54e62a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ooyeku/olang/releases/download/v#{version}/olang-#{version}-linux-arm64.tar.gz"
      sha256 "9011bb22ca35bce34d99b15acd94b02113c3a9b5f7c993b88993b679e5caf89a"
    end
    on_intel do
      url "https://github.com/ooyeku/olang/releases/download/v#{version}/olang-#{version}-linux-x64.tar.gz"
      sha256 "494b7031b24a0d09e70a4f73c8e234ef3dbc7fb053a132f12a43c0924967a9fd"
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
