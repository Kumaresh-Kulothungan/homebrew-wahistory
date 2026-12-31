class WaHistory < Formula
  desc "Search encrypted WhatsApp notification previews on macOS"
  homepage "https://github.com/Kumaresh-Kulothungan/WAHistory"
  url "https://github.com/Kumaresh-Kulothungan/WAHistory/releases/download/v2.1.0/WAHistory-source.zip"
  version "2.1.0"
  sha256 "806cef2a642a9ab59c09b43dbe8b1f5c046c1ec08ea9c1d666e54ab9d3240658"
  license "MIT"

  depends_on macos: :sonoma

  def install
    # Provision the device key only when the logged-in user runs setup.
    # Keep a complete source tree for the viewer's offline source browser.
    root = File.exist?("Files.txt") ? Pathname.pwd : Pathname.pwd/"WAHistory"
    (root/"Files.txt").readlines(chomp: true).each do |file|
      odie "Unexpected filename" if file != File.basename(file) || (root/file).symlink?
      libexec.install root/file
    end
    (bin/"wa-history").write <<~EOS
      #!/bin/zsh
      set -eu
      src="#{libexec}"
      app="$HOME/Applications/WA History.app"
      case "${1:-open}" in
        --version|-v) echo "WA History #{version}" ;;
        install|update) exec /bin/zsh "$src/Install.command" ;;
        status) exec /bin/zsh "$src/Status.command" ;;
        verify) exec /bin/zsh "$src/Verify.command" ;;
        uninstall) exec /bin/zsh "$src/Uninstall.command" ;;
        open)
          if [[ -d "$app" ]]; then exec /usr/bin/open "$app"; fi
          exec /bin/zsh "$src/Install.command" ;;
        *) echo 'Usage: wa-history [open|install|update|status|verify|uninstall|--version]' >&2; exit 2 ;;
      esac
    EOS
  end

  def caveats
    <<~EOS
      Run wa-history install to build and open the app for this account.
      Requires Secure Enclave and the macOS 26 SDK or newer.
      Select only db2 when prompted. Leave Full Disk Access off.
      After upgrading the formula run wa-history update.
      For complete removal run wa-history uninstall before brew uninstall wa-history.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wa-history --version")
    assert_path_exists libexec/"Files.txt"
    (libexec/"Files.txt").readlines(chomp: true).each do |file|
      assert_path_exists libexec/file
    end
    assert_predicate libexec/"build.sh", :executable?
  end
end
