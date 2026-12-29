class Uxc < Formula
  desc "Universal X-Protocol CLI"
  homepage "https://github.com/holon-run/uxc"
  license "MIT"
  version "0.27.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.27.0/uxc-v0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "8d304a699ce7d9c18fb404853541acaa837d752be3bc545c88a54bf7966b03bb"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.27.0/uxc-v0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "570ba626759c84cea5185f09f597234c970f076c7321d868108c0b35577e0153"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.27.0/uxc-v0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be2fb2b54ce06ef22214b60424b4dfcd28d10c300256f0c173be6200ba4059e6"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.27.0/uxc-v0.27.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83c9f1fe54a9bd31889a8d8cd1f94e56a812b145f04251e67d7223d222ae87bf"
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
