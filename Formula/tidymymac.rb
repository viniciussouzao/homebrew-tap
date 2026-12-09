class Tidymymac < Formula
  desc "macOS storage cleanup tool with an interactive TUI"
  homepage "https://github.com/viniciussouzao/tidymymac"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.4.0/tidymymac-v1.4.0-darwin-arm64.tar.gz"
    sha256 "8430ca37817b66f481da7235456abf542c049ca170801d7ee31a2eb55566d127"
  else
    url "https://github.com/viniciussouzao/tidymymac/releases/download/v1.4.0/tidymymac-v1.4.0-darwin-amd64.tar.gz"
    sha256 "455e710d162f0836f08ec3eab50c6c1320eafcb8dcddc114cd628daca8262af8"
  end

  def install
    binary_name = Hardware::CPU.arm? ? "tidymymac-darwin-arm64" : "tidymymac-darwin-amd64"
    bin.install binary_name => "tidymymac"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/tidymymac version")
  end
end
