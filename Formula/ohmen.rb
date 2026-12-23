# Made by tools/homebrew_formula.sh in ooyeku/ohmen. Change it there: the
# next release writes over this copy.
class Ohmen < Formula
  desc "Terminal dashboard for news, markets, notes and to-dos"
  homepage "https://github.com/ooyeku/ohmen"
  url "https://github.com/ooyeku/ohmen/releases/download/v0.3.2/ohmen-0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "a5d577db7c21097cd9dc48d4ee67f4f81c04ce08e080ac8ebbc5002df29c9aa4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ooyeku/ohmen/releases/download/v0.3.2/ohmen-0.3.2-linux-x64.tar.gz"
      sha256 "188c51353776f4b5057e160d22fd08b05b01d1eaf7107019da55b974729b3828"
    end
  end

  def install
    bin.install "ohmen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ohmen version")
  end
end
