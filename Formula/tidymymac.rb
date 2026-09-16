class Tidymymac < Formula
  desc "macOS storage cleanup tool with an interactive TUI"
  homepage "https://github.com/viniciussouzao/tidymymac"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.3.0/tidymymac-v1.3.0-darwin-arm64.tar.gz"
    sha256 "bc60b4fb827c66b8bf0efd0f78ecc0c8d697e22682db2073e563dd2440dfbc14"
  else
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.3.0/tidymymac-v1.3.0-darwin-amd64.tar.gz"
    sha256 "89f09f272e27a404cb62f868f89e59c0091611cde754be29dab4f81eff3b1459"
  end

  def install
    binary_name = Hardware::CPU.arm? ? "tidymymac-darwin-arm64" : "tidymymac-darwin-amd64"
    bin.install binary_name => "tidymymac"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/tidymymac version")
  end
end
