# homebrew-tap

Official Homebrew Cask tap for Andre Dyson's macOS apps (Apple Silicon).

## Quick Install

```bash
brew tap andreedyson/tap
brew install --cask quotabar sidetuck pinsnap stash
```

> On Homebrew 7+, trust the tap once if prompted: `brew trust andreedyson/tap`.

Or install any app directly without tapping first:

```bash
brew install --cask andreedyson/tap/quotabar
brew install --cask andreedyson/tap/sidetuck
brew install --cask andreedyson/tap/pinsnap
brew install --cask andreedyson/tap/stash
```

## Available Casks

| Cask | App | Min macOS | Description |
| --- | --- | --- | --- |
| `quotabar` | [QuotaBar](https://github.com/andreedyson/quota-bar) | macOS 15+ | Menu bar AI quota tracker, pace marks, and thermal-aware awake guard |
| `sidetuck` | [Sidetuck](https://github.com/andreedyson/sidetuck) | macOS 15+ | Native macOS to-do drawer that tucks cleanly into your screen edge |
| `pinsnap` | [PinSnap](https://github.com/andreedyson/pinsnap) | macOS 12+ | Screenshot-to-prompt annotator for AI coding agents |
| `stash` | [Stash](https://github.com/andreedyson/stash) | macOS 14+ | Menu bar vault for screenshots, snippets, and web links with Vision OCR |

## Upgrade

```bash
brew upgrade --cask quotabar sidetuck pinsnap stash
```

## Unsigned Apps & Gatekeeper

These apps are open-source and ad-hoc signed (no paid Apple Developer notarization). If macOS Gatekeeper warns that the app is damaged or cannot be opened, remove the quarantine attribute:

```bash
xattr -dr com.apple.quarantine /Applications/QuotaBar.app
xattr -dr com.apple.quarantine /Applications/Sidetuck.app
xattr -dr com.apple.quarantine /Applications/PinSnap.app
xattr -dr com.apple.quarantine /Applications/Stash.app
```

Or pass `--no-quarantine` during install:

```bash
brew install --cask --no-quarantine andreedyson/tap/quotabar
```

## Maintainer: Bumping a Cask

```bash
./scripts/bump-cask.sh <cask> <version> [sha256]
```

If `[sha256]` is omitted, the script downloads the release URL from the cask and computes the SHA-256 automatically.
