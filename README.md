# 🍺 WA History for Homebrew

Install [WA History](https://github.com/Kumaresh-Kulothungan/WAHistory) using the installer or build from source.

## Install

### Prebuilt installer

```sh
brew install --cask kumaresh-kulothungan/wahistory/wa-history-installer
open -a "Install WA History"
```

Homebrew places the **installer** in Applications. Open it to finish setup. The preview is ad hoc signed. If Gatekeeper blocks it, keep protections enabled and build from source. To update, run `brew upgrade --cask wa-history-installer` and reopen the installer. Removing the cask removes the installer only.

### Build locally with Homebrew

```sh
brew install kumaresh-kulothungan/wahistory/wa-history
wa-history install
```

Both methods require macOS 14 or newer and Secure Enclave. The formula requires up-to-date Apple Command Line Tools with macOS SDK 26 or newer. Select only the **db2** folder on first launch. Leave Full Disk Access off.

## Everyday commands for the source formula

| Command | Action |
| --- | --- |
| `wa-history` | Open the app |
| `wa-history status` | Check the background reader |
| `wa-history verify` | Test a new notification |

## Upgrade the source formula

```sh
brew update
brew upgrade wa-history
wa-history update
```

## Remove the source formula

Run `wa-history uninstall` first if you want to delete the app, reader, device key reference and local history. It requires typing DELETE and cannot be undone. Then run `brew uninstall wa-history` and optionally `brew untap kumaresh-kulothungan/wahistory`. Removing the formula alone leaves your archive and apps intact.

## Maintainers

When publishing a release, update the version and installer checksum in `Casks/wa-history-installer.rb`. Also update the source ZIP URL, version and SHA-256 in [wa-history.rb](wa-history.rb). Review the [security model](https://github.com/Kumaresh-Kulothungan/WAHistory/blob/main/SECURITY.md) and [artwork licenses](https://github.com/Kumaresh-Kulothungan/WAHistory/blob/main/ARTWORK.md).
