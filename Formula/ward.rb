class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.75/ward-darwin-arm64.tar.gz"
  version "0.1.75"
  sha256 "8960bda5c76652d44b30476dc75187a9c2bb49e2027e0ae91c8e55afe00114a8"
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
