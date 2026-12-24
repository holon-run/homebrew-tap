class Uxc < Formula
  desc "Universal X-Protocol CLI"
  homepage "https://github.com/holon-run/uxc"
  license "MIT"
  version "0.24.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.24.0/uxc-v0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ed31a6f2b3dc3ae5fc039bcba620a314b7eace5aa303f760dc1339096f1e650"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.24.0/uxc-v0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "1faad214dd06006a089c34f85e92c218310d0eec26c02ef52bc4e6e606cb9c64"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/uxc/releases/download/v0.24.0/uxc-v0.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c4bfd67acb9b3bdb55f2803ac34fe997a742b43615f2f638061ffeb9077a641"
    else
      url "https://github.com/holon-run/uxc/releases/download/v0.24.0/uxc-v0.24.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10097d7c234468b05e791875e76b02dffe2e21c215dd218c0ec818849297a68c"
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
