class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.69/ward-darwin-arm64.tar.gz"
  version "0.1.69"
  sha256 "85720a1cc071cbb9c48e6bfc2ce39bb08232ac5630a184598bebb50139549a95"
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
