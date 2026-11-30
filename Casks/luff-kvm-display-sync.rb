cask "luff-kvm-display-sync" do
  version "0.1.2"
  sha256 "c019d8b6c0ac6924babdebeb0f2d8d02b92fc74398750245309851faecf83ce4"

  url "https://github.com/luff-llc/kvm-display-sync/releases/download/v#{version}/KVM-Display-Sync-#{version}-macOS-arm64.zip"
  name "KVM Display Sync by LUFF"
  desc "Keep the desktop layout in sync with a monitor's KVM switch"
  homepage "https://github.com/luff-llc/kvm-display-sync"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "KVM Display Sync.app"

  uninstall quit: "com.luff.kvm-display-sync"

  caveats <<~EOS
    Open KVM Display Sync and complete its monitor/USB setup once.
    The background service continues after the app quits.
    Before uninstalling, use Uninstall Service in the app or run
    ~/.local/bin/kvm-display-sync uninstall.
  EOS
end
