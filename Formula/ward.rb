class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.65/ward-darwin-arm64.tar.gz"
  version "0.1.65"
  sha256 "6459a1ee12b99b361c1eb308fd349a6e2b42b5cca667e6405f7f1013406a90f2"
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
