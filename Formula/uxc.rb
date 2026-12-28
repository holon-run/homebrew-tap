class Uxc < Formula
  desc "Universal X-Protocol CLI"
  homepage "https://github.com/holon-run/uxc"
  license "MIT"
  version "0.26.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.26.0/uxc-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "58cd65659a8d709237208448a0e0fd4cbdbf9f66bce10f6b25bd4dbf1c03bdf0"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.26.0/uxc-v0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "a7c776c040c918eefbdf56e614b3fbe7d35f43e1ef0747994eda011b21306f57"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.26.0/uxc-v0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9582b0668e7f64ad40f39342d447de9e144201b198190965c205a722d722758f"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.26.0/uxc-v0.26.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2b01abfbdaac6a868123a907472c5a3440d3512c62704694e57a0cba7b10003"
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
