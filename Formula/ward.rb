class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.63/ward-darwin-arm64.tar.gz"
  version "0.1.63"
  sha256 "dfad64e5533d6b23b1594cee1b39cf4d36124b0f2142abe3a67a2cdb923a7766"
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
