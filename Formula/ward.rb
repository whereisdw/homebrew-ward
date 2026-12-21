class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.62/ward-darwin-arm64.tar.gz"
  version "0.1.62"
  sha256 "a95121e8c768bffae38706d82c0ae9fb536d58d6b76dfee82bc8970a114d0d74"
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
