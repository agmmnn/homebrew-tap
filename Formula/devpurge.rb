class Devpurge < Formula
  desc "Safe, modular macOS CLI to reclaim disk space from developer caches"
  homepage "https://github.com/agmmnn/devpurge"
  url "https://github.com/agmmnn/devpurge/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "db68fcfce4183600ee1d52e7a63c6cce4418a4aac3fba9b1708f4c1ce47a5bb6"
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
