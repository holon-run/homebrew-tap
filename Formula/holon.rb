class Holon < Formula
  desc "Headless, event-driven runtime for long-lived agents"
  homepage "https://github.com/holon-run/holon"
  version "0.65.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/holon-run/holon/releases/download/v0.65.0/holon-darwin-arm64.tar.gz"
      sha256 "b330cd627b9b913ede305a58e20a81677efb4c564de70c3056d2368bae2132ff"
    else
      url "https://github.com/holon-run/holon/releases/download/v0.65.0/holon-darwin-amd64.tar.gz"
      sha256 "84435c8666530b735fe6de234f7b7e563a597a76d8dc5390a79c246355525d15"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/holon-run/holon/releases/download/v0.65.0/holon-linux-amd64.tar.gz"
      sha256 "74b57fa1e26314c5aad7e24476688b6771bddf94b62f6d28869875fad0a9bc52"
    else
      odie "Holon does not publish a Linux ARM64 binary yet"
    end
  end

  def install
    bin.install "holon"
  end

  test do
    assert_match "0.65.0", shell_output("#{bin}/holon --version")
  end
end
