class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.5/ward-darwin-arm64.tar.gz"
  version "0.1.5"
  sha256 "a48f8368d532fb6a23dd4c7b507f996beac2237595bb9db4aa19c9d02076f31e"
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
