class Micropage < Formula
  desc "Keep .page files in git and publish static sites to micropage.sh"
  homepage "https://github.com/micropage-sh/cli"
  version "2.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/micropage-sh/cli/releases/download/v2.15.0/micropage-darwin-arm64.tar.gz"
      sha256 "7da28b25965b72c0e433a37ff5006042ad1f61b7098b6865fca5cca55dfb1abe"
    else
      url "https://github.com/micropage-sh/cli/releases/download/v2.15.0/micropage-darwin-amd64.tar.gz"
      sha256 "f4a21ac4d771eea3ab1ee78b168c5cd47cc9778f84e11426fdaaf8db2ac2ff26"
    end
  end

  on_linux do
    url "https://github.com/micropage-sh/cli/releases/download/v2.15.0/micropage-linux-amd64.tar.gz"
    sha256 "5961c484a78f72a67771590188764f69f71f9eaa765a44408932a368f9710a0a"
  end

  def install
    bin.install "micropage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/micropage --version")
  end
end
