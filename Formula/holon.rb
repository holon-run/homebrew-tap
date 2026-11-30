class Holon < Formula
  desc "Headless, event-driven runtime for long-lived agents"
  homepage "https://github.com/holon-run/holon"
  version "0.63.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/holon/releases/download/v0.63.0/holon-darwin-arm64.tar.gz"
      sha256 "a71b8585704bb2f358bd60d4ab1deb1135495442d623a9b6ab6b165809da4924"
    else
      url "https://github.com/holon-run/holon/releases/download/v0.63.0/holon-darwin-amd64.tar.gz"
      sha256 "6c84de247ca108da88f447400fbc247dded222b0af7cc903b0ce1548e7a53b5d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/holon-run/holon/releases/download/v0.63.0/holon-linux-amd64.tar.gz"
      sha256 "44d1da751acb9edcef39cfa85b98520db44ddefb5a1768f4c37dd20a08d4f756"
    else
      odie "Holon does not publish a Linux ARM64 binary yet"
    end
  end

  def install
    bin.install "holon"
  end

  test do
    assert_match "0.63.0", shell_output("#{bin}/holon --version")
  end
end
