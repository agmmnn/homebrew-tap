class Devpurge < Formula
  desc "Safe, modular macOS CLI to reclaim disk space from developer caches"
  homepage "https://github.com/agmmnn/devpurge"
  url "https://github.com/agmmnn/devpurge/archive/refs/tags/v1.5.2.tar.gz"
  sha256 "d5365295e06c882cfe04e1a53d1d6d80dd73ce14f48ad4fbab9dbf097ab4f9a4"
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
