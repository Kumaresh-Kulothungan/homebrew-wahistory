cask "wa-history-installer" do
  version "2.1.0"
  sha256 "31de5a3c2a20f752e37bac9ef72e448010afaf41a31f4edf7ee6aae1303191d7"

  url "https://github.com/Kumaresh-Kulothungan/WAHistory/releases/download/v#{version}/WAHistory-macOS.zip"
  name "WA History Installer"
  desc "Installer for a local WhatsApp notification archive"
  homepage "https://github.com/Kumaresh-Kulothungan/WAHistory"

  depends_on macos: ">= :sonoma"

  app "Install WA History.app"

  caveats <<~EOS
    Open Install WA History from Applications to finish setup for your account.
    Requires Secure Enclave. Approve only the db2 folder. Keep Full Disk Access off.
    This preview is ad hoc signed and has not been notarized by Apple.
    If Gatekeeper blocks it, keep protections enabled and build from source.
    Uninstalling this cask removes the installer only.
  EOS
end
