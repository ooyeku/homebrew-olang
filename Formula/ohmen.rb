# Made by tools/homebrew_formula.sh in ooyeku/ohmen. Change it there: the
# next release writes over this copy.
class Ohmen < Formula
  desc "Terminal dashboard for news, markets, notes and to-dos"
  homepage "https://github.com/ooyeku/ohmen"
  url "https://github.com/ooyeku/ohmen/releases/download/v0.4.0/ohmen-0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "71541c5ad832a7259c11b8f1495dd99ea67a7e95d10d2dac09cf2d1c57739893"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ooyeku/ohmen/releases/download/v0.4.0/ohmen-0.4.0-linux-x64.tar.gz"
      sha256 "2d644dc58153ddbca2c64c63c4e96491db9704648eca95095d2b7e607a6b0b30"
    end
  end

  def install
    bin.install "ohmen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ohmen version")
  end
end
