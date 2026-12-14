class Tidymymac < Formula
  desc "macOS storage cleanup tool with an interactive TUI"
  homepage "https://github.com/viniciussouzao/tidymymac"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.4.2/tidymymac-v1.4.2-darwin-arm64.tar.gz"
    sha256 "6abbcea4e4c4e57267bd2b4693c91b11e1398c437efc1b1a630432962d881e23"
  else
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.4.2/tidymymac-v1.4.2-darwin-amd64.tar.gz"
    sha256 "ded3ba7151aef36b059e3bcab0f18b63920f8a1bfb57fc191f1ce0e9fe8a746c"
  end

  def install
    binary_name = Hardware::CPU.arm? ? "tidymymac-darwin-arm64" : "tidymymac-darwin-amd64"
    bin.install binary_name => "tidymymac"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/tidymymac version")
  end
end
