class Uxc < Formula
  desc "Universal X-Protocol CLI"
  homepage "https://github.com/holon-run/uxc"
  license "MIT"
  version "0.25.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.25.0/uxc-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "9d4aa4a9feb52b6e8d5216e01a62b10f77c4004c4e4f0fc0b3fcb516e31ecb52"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.25.0/uxc-v0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "df0eb3a5eac33232cf2376a930608dc169b057c395b39193ae8a7bf98971983c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.25.0/uxc-v0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94d7f9460dd965f23707c1ceecdf7d6113e81d165ccc7dfffb1a09a1aaca9187"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.25.0/uxc-v0.25.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13e12f765913e4a28bd285249001d1f59a51f0b3639cc1ccea13e2f8d6fbce45"
    end
  end

  def install
    bin.install "uxc"
  end

  test do
    output = shell_output("#{bin}/uxc --version")
    assert_match version.to_s, output
  end
end
