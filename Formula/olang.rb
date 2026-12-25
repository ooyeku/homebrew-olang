# Homebrew formula for olang, generated from dist/homebrew/olang.rb.tmpl
# in the olang repo by `tools/release-mac.sh homebrew` (version and
# checksums from the release's SHA256SUMS), and pushed to
# Formula/olang.rb in the ooyeku/homebrew-olang tap. Edit the template,
# never the tap copy; the next release propagates it.
class Olang < Formula
  desc "Dynamically typed functional language with a tiered interpreter/VM/JIT runtime"
  homepage "https://github.com/open-lang/olang"
  license "MIT"
  version "1.2.2"

  on_macos do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-arm64.tar.gz"
      sha256 "f2d9557b4230d00a016423e840f2c29f1ba7e341faba9dd2c949067944c05404"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-macos-x64.tar.gz"
      sha256 "b728ec53d54dd7a0e41596c8870de286ba377fa9a2b647f99a37334158aba19f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-arm64.tar.gz"
      sha256 "0fae14dd27882526a39a655e361962b2b658f61b0d42b0b9edf192208af067c3"
    end
    on_intel do
      url "https://github.com/open-lang/olang/releases/download/v#{version}/olang-#{version}-linux-x64.tar.gz"
      sha256 "0e535ed01d2a19344094f55c879e4ed36f76653ad91a46e74223f812662979a6"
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
