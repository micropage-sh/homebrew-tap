class Micropage < Formula
  desc "Keep .page files in git and publish static sites to micropage.sh"
  homepage "https://github.com/micropage-sh/cli"
  version "2.12.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/micropage-sh/cli/releases/download/v2.12.1/micropage-darwin-arm64.tar.gz"
      sha256 "f2e094494dbb583a6ffd39072a9fc225ea1c9254730c0767b4dd7b8000f3e6e1"
    else
      url "https://github.com/micropage-sh/cli/releases/download/v2.12.1/micropage-darwin-amd64.tar.gz"
      sha256 "95724cf7dcd5d2ce2af16866d9ad66b2c8eb4fb0e094094b3d00843e088091e1"
    end
  end

  on_linux do
    url "https://github.com/micropage-sh/cli/releases/download/v2.12.1/micropage-linux-amd64.tar.gz"
    sha256 "77781c303d6a8194fdf7ebf7134189c4b1d7980097452507a06ed8cf28ae7829"
  end

  def install
    bin.install "micropage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/micropage --version")
  end
end
