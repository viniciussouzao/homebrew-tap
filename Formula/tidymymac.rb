class Tidymymac < Formula
  desc "macOS storage cleanup tool with an interactive TUI"
  homepage "https://github.com/viniciussouzao/tidymymac"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.4.1/tidymymac-v1.4.1-darwin-arm64.tar.gz"
    sha256 "a65197890a4e7862163617bcb9f92a2cf93ff0cb3e9ddbed750882836fe06787"
  else
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.4.1/tidymymac-v1.4.1-darwin-amd64.tar.gz"
    sha256 "36280a4c8d5d8ff94b72a3da1ca4dd480cbc97d3c5191ab115b8b4d053287e3e"
  end

  def install
    binary_name = Hardware::CPU.arm? ? "tidymymac-darwin-arm64" : "tidymymac-darwin-amd64"
    bin.install binary_name => "tidymymac"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/tidymymac version")
  end
end
