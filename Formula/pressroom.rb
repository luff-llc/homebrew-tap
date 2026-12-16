class Pressroom < Formula
  desc "Gatekeeper for the work agents run on a machine"
  homepage "https://github.com/luff-llc/pressroom"
  url "https://github.com/luff-llc/pressroom/releases/download/v0.3.19/Pressroom-0.3.19-macOS-arm64.zip",
      using: :nounzip
  sha256 "91abfae474c31d05f0047051decdc798ce91a4ed303b9948d058c131e1f04ac7"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos


  def install
    # ditto, not unzip: the zip keeps extended attributes as ._ entries, which unzip would
    # write into the app as files and so break its code signature.
    system "ditto", "-x", "-k", cached_download, prefix
    %w[pressroom press devdisk].each do |tool|
      bin.install_symlink prefix/"Pressroom.app/Contents/MacOS/#{tool}"
    end
  end

  def caveats
    <<~EOS
      The daemon runs from a LaunchAgent labelled works.luff.pressroom. After an upgrade,
      restart it once nothing runs or waits:
        pressroom service restart
      press is the agents' allowlist: `press allowlist` prints the harness rules.
    EOS
  end

  test do
    assert_match "pressroom #{version}", shell_output("#{bin}/pressroom version")
    assert_match "press:", shell_output("#{bin}/press help")
  end
end
