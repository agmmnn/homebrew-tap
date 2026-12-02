class Devpurge < Formula
  desc "Safe, modular macOS CLI to reclaim disk space from developer caches"
  homepage "https://github.com/agmmnn/devpurge"
  url "https://github.com/agmmnn/devpurge/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "48f002d461763d1a37de1385ea7052e133e2f2ff9f0046cf520ff9d4fb96ddd2"
  head "https://github.com/agmmnn/devpurge.git", branch: "master"

  depends_on :macos

  def install
    bin.install "devpurge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devpurge --version")
    assert_match "Usage:", shell_output("#{bin}/devpurge --help")
  end
end
