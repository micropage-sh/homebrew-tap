class Micropage < Formula
  desc "Keep .page files in git and publish static sites to micropage.sh"
  homepage "https://github.com/micropage-sh/cli"
  version "2.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/micropage-sh/cli/releases/download/v2.16.0/micropage-darwin-arm64.tar.gz"
      sha256 "3df8ea37f0ac83f47697ed6f71a3209d670eab784baacc7fffd73ef3831d0e65"
    else
      url "https://github.com/micropage-sh/cli/releases/download/v2.16.0/micropage-darwin-amd64.tar.gz"
      sha256 "f2cbecab1616cee2bc90aaf90b80c91f834f80f7f24dd4db1fd3b4ed4b11e6c5"
    end
  end

  on_linux do
    url "https://github.com/micropage-sh/cli/releases/download/v2.16.0/micropage-linux-amd64.tar.gz"
    sha256 "aeb28a44bce1ef1d78dc166e06a17042bf9a983e425a961112a53108cf8cccc3"
  end

  def install
    bin.install "micropage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/micropage --version")
  end
end
