class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.61/ward-darwin-arm64.tar.gz"
  version "0.1.61"
  sha256 "49d245e5420674b02bbbd51aa5119bd5ad3c70b91e0a2f3cfd431c0754cb27ce"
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
