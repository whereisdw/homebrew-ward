class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.68/ward-darwin-arm64.tar.gz"
  version "0.1.68"
  sha256 "061e3013caaa2ea9ec27b1dcbf8ca148d47d6c3b30e8a5794d58fae03f741efe"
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
