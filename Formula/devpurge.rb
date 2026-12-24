class Devpurge < Formula
  desc "Safe, modular macOS CLI to reclaim disk space from developer caches"
  homepage "https://github.com/agmmnn/devpurge"
  url "https://github.com/agmmnn/devpurge/archive/refs/tags/v1.5.3.tar.gz"
  sha256 "fe572fe53c8b3ce69d639257e633793b88dad125ff64911b1fec6e1c12662c0b"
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
