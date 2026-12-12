class Pressroom < Formula
  desc "Gatekeeper for the work agents run on a machine"
  homepage "https://github.com/luff-llc/pressroom"
  url "https://github.com/luff-llc/pressroom/releases/download/v0.3.17/Pressroom-0.3.17-macOS-arm64.zip",
      using: :nounzip
  sha256 "d3a3ceda5c200e088fe0f9c6ba4f70cb2d349119cb08a2a36834a86d86d272ec"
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
