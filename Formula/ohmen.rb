# Made by tools/homebrew_formula.sh in ooyeku/ohmen. Change it there: the
# next release writes over this copy.
class Ohmen < Formula
  desc "Terminal dashboard for news, markets, notes and to-dos"
  homepage "https://github.com/ooyeku/ohmen"
  url "https://github.com/ooyeku/ohmen/releases/download/v0.3.3/ohmen-0.3.3-macos-arm64.tar.gz"
  version "0.3.3"
  sha256 "b4518acc059fdf5f8ee73146a84a81f6624898e2a11964b00d19e3c882754ea2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ooyeku/ohmen/releases/download/v0.3.3/ohmen-0.3.3-linux-x64.tar.gz"
      sha256 "52151f79dc06befecfd419fe85c02bfc6b186f00bf98ec04b05e734899b9eacb"
    end
  end

  def install
    bin.install "ohmen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ohmen version")
  end
end
