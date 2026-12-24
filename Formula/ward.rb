class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.67/ward-darwin-arm64.tar.gz"
  version "0.1.67"
  sha256 "fe01f43d379d7d7b496b94f9a4ae1a2bb5cdc91e6298d3f2b0c9fbf1c7d7892e"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ward"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ward --version")
  end
end
