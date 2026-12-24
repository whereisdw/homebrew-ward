class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.66/ward-darwin-arm64.tar.gz"
  version "0.1.66"
  sha256 "068d192bcdba169a6147c53bdbbc05c55184785ea1c9b60e8d677c6f28bb2758"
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
