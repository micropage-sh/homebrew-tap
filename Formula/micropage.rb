class Micropage < Formula
  desc "Keep .page files in git and publish static sites to micropage.sh"
  homepage "https://github.com/micropage-sh/cli"
  version "2.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/micropage-sh/cli/releases/download/v2.13.0/micropage-darwin-arm64.tar.gz"
      sha256 "10590222260b64fd3c09c05359068a335fcc3f89e990d95338e6049826ba41be"
    else
      url "https://github.com/micropage-sh/cli/releases/download/v2.13.0/micropage-darwin-amd64.tar.gz"
      sha256 "600cc4c61f0e5c8673a78c5f9647b8a859d309332cc90e6ac13b1fd58eca6bdd"
    end
  end

  on_linux do
    url "https://github.com/micropage-sh/cli/releases/download/v2.13.0/micropage-linux-amd64.tar.gz"
    sha256 "37018433d9398320ea52d3cc0f9bd2f76fd9385750ad1b016bd702736e10481f"
  end

  def install
    bin.install "micropage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/micropage --version")
  end
end
