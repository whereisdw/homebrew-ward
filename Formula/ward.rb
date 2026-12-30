class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.71/ward-darwin-arm64.tar.gz"
  version "0.1.71"
  sha256 "bb62a3f7987b316f4e647d71489992ef2700d26b999a8b2e2fb521ecb42d15c2"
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
