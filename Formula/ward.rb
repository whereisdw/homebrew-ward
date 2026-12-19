class Ward < Formula
  desc "See what your AI coding agents (Claude Code, Codex) already did on your Mac"
  homepage "https://github.com/whereisdw/ward"
  url "https://github.com/whereisdw/ward/releases/download/v0.1.4/ward-darwin-arm64.tar.gz"
  version "0.1.4"
  sha256 "daec1af9ced0d9b001fddd913c167b8ef77709f1252b192d44d88ec857eb69d6"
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
