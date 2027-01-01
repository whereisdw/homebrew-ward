class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.74/ward-darwin-arm64.tar.gz"
  version "0.1.74"
  sha256 "ae55cde1f7f2e2b82c9dd34e7855b94ca0eb4eafc900a30e082c89d652df8714"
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
