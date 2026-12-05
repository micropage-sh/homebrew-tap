class Micropage < Formula
  desc "Keep .page files in git and publish static sites to micropage.sh"
  homepage "https://github.com/micropage-sh/cli"
  version "2.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/micropage-sh/cli/releases/download/v2.14.0/micropage-darwin-arm64.tar.gz"
      sha256 "2233ef8042d2d8fb4b7165c66fb9604cba0844cb5484c554fe6d2c7e2deb1c1d"
    else
      url "https://github.com/micropage-sh/cli/releases/download/v2.14.0/micropage-darwin-amd64.tar.gz"
      sha256 "d26eb8c9825255d8bee0ba10f4ad7c0cdbbbf4f570b4cdf489c6e3ada233da47"
    end
  end

  on_linux do
    url "https://github.com/micropage-sh/cli/releases/download/v2.14.0/micropage-linux-amd64.tar.gz"
    sha256 "9c07593bded485a13dfb33452f9735312de1bb282b9baa0984bd7f02fe0fd2ad"
  end

  def install
    bin.install "micropage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/micropage --version")
  end
end
