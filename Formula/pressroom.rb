class Pressroom < Formula
  desc "Gatekeeper for the work agents run on a machine"
  homepage "https://github.com/luff-llc/pressroom"
  url "https://github.com/luff-llc/pressroom/releases/download/v0.2.2/pressroom-0.2.2-macos-arm64.tar.gz"
  sha256 "bd90455e36435909067940c8eca3f1c091d3ec39d2888a0650624ad8b2ceddf7"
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
