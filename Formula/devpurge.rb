class Devpurge < Formula
  desc "Safe, modular macOS CLI to reclaim disk space from developer caches"
  homepage "https://github.com/agmmnn/devpurge"
  url "https://github.com/agmmnn/devpurge/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "32091232671603072ba8f86cf2aabef775cb8df90c8416426c9efe56dc806a62"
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
