class Holon < Formula
  desc "Headless, event-driven runtime for long-lived agents"
  homepage "https://github.com/holon-run/holon"
  version "0.64.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/holon/releases/download/v0.64.0/holon-darwin-arm64.tar.gz"
      sha256 "a04ddc14facdb65ffca475b3c13cf41f2e190b3af2e755463f80ae9bd2d3f3c5"
    else
      url "https://github.com/holon-run/holon/releases/download/v0.64.0/holon-darwin-amd64.tar.gz"
      sha256 "f9a58f011053e9399669882ae456d33532d68243a48b2fa4c4d2df19c4403088"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/holon-run/holon/releases/download/v0.64.0/holon-linux-amd64.tar.gz"
      sha256 "23abb47fe9f977fc7f4a9abad1d49ee45cd1ade14165dec00969c5f9ac0744cb"
    else
      odie "Holon does not publish a Linux ARM64 binary yet"
    end
  end

  def install
    bin.install "holon"
  end

  test do
    assert_match "0.64.0", shell_output("#{bin}/holon --version")
  end
end
