class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.64/ward-darwin-arm64.tar.gz"
  version "0.1.64"
  sha256 "ae4cd7ddc2ac2395a0c55fff349e20ad023bd452385229d1675e915878ca9354"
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
