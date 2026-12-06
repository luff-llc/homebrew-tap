class Devdisk < Formula
  desc "Explain and reclaim disk space used by local development"
  homepage "https://github.com/luff-llc/devdisk"
  url "https://github.com/luff-llc/devdisk/archive/refs/tags/v0.10.6.tar.gz"
  sha256 "da86c23f1c646fdc9492bbf9a7bc240e419faf19b7c5f39388ef118cb0faa5e4"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "devdisk"
    bin.install ".build/release/devdisk"
  end

  def caveats
    <<~EOS
      devdisk clean is a dry run until you add --apply.
      Run devdisk guide for conventions to paste into AGENTS.md or CLAUDE.md.
      Simulator leases and the size cache are kept in ~/.local/state/devdisk.
    EOS
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/devdisk help")
    assert_match "pressure", shell_output("#{bin}/devdisk status")
  end
end
