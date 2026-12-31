# 🍺 WA History for Homebrew

Install [WA History](https://github.com/Kumaresh-Kulothungan/WAHistory) from the checked source release. The build runs locally on your Mac.

## Install

```sh
brew install kumaresh-kulothungan/wahistory/wa-history
wa-history install
```

You need macOS 14 or newer, Secure Enclave and Apple Command Line Tools with macOS SDK 26 or newer. Select only the **db2** folder on first launch. Leave Full Disk Access off.

## Everyday commands

| Command | Action |
| --- | --- |
| `wa-history` | Open the app |
| `wa-history status` | Check the background reader |
| `wa-history verify` | Test a new notification |

## Upgrade

```sh
brew update
brew upgrade wa-history
wa-history update
```

## Remove

Run `wa-history uninstall` first if you want to delete the app, reader, device key reference and local history. It requires typing DELETE and cannot be undone. Then run `brew uninstall wa-history` and optionally `brew untap kumaresh-kulothungan/wahistory`. Removing the formula alone leaves your archive and apps intact.

## Maintainers

When publishing a release, update the source ZIP URL, version and SHA-256 in [wa-history.rb](wa-history.rb). Review the [security model](https://github.com/Kumaresh-Kulothungan/WAHistory/blob/main/SECURITY.md) and [artwork licenses](https://github.com/Kumaresh-Kulothungan/WAHistory/blob/main/ARTWORK.md).
