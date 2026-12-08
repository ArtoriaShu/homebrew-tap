# ArtoriaShu Homebrew tap

Install ParcelZip on Apple Silicon Macs running macOS 14 or later.

```sh
brew install --cask artoriashu/tap/parcelzip
```

Current ParcelZip releases use ad-hoc signing. If macOS blocks the app on first launch, see the macOS note in the [ParcelZip release](https://github.com/ArtoriaShu/ParcelZip/releases/latest).

```sh
brew update
brew upgrade --cask artoriashu/tap/parcelzip
```

## Updating ParcelZip

After publishing a stable ParcelZip release, update the version and DMG SHA-256 in the [cask](Casks/parcelzip.rb). The cask uses the version to construct the download URL.
