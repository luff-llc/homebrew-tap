class Pressroom < Formula
  desc "Gatekeeper for the work agents run on a machine"
  homepage "https://github.com/luff-llc/pressroom"
  url "https://github.com/luff-llc/pressroom/releases/download/v0.2.4/pressroom-0.2.4-macos-arm64.tar.gz"
  sha256 "cb2798391f5be27d2f504e589a0a2b5f18234321b8dd87e5d33dd95759faffce"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pressroom"
  end

  def caveats
    <<~EOS
      The daemon runs from a LaunchAgent labelled works.luff.pressroom. After an upgrade,
      restart it once nothing runs or waits:
        pressroom service restart
    EOS
  end

  test do
    assert_match "pressroom #{version}", shell_output("#{bin}/pressroom version")
  end
end
