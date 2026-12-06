class Devdisk < Formula
  desc "Explain and reclaim disk space used by local development"
  homepage "https://github.com/luff-llc/devdisk"
  url "https://github.com/luff-llc/devdisk/archive/refs/tags/v0.10.9.tar.gz"
  sha256 "c0ee1f1d621de871692c9b19d07374bb5705576add1c7ae9dc9abed0384f9edb"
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
