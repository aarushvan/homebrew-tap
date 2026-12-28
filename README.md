# Aorta for Apple silicon

Aorta for macOS is an **unsigned preview**: the Apple silicon DMG is ad-hoc signed and not notarized by Apple. macOS 15 (Sequoia) or later is required.

## Install

```sh
brew install --cask aarushvan/tap/aorta
```

If Homebrew asks about trusting the tap or cask, run:

```sh
brew tap aarushvan/tap
brew trust --cask aarushvan/tap/aorta
```

Update with `brew upgrade --cask aorta`. Uninstall with `brew uninstall --cask aorta`, or add `--zap` to also remove Aorta's settings and caches.

## First launch

Because this preview is ad-hoc signed and not notarized, Gatekeeper may block the first launch. If you trust the verified download (checksums are in the [release notes](https://github.com/aarushvan/Aorta/releases/latest)), either:

- Open **System Settings → Privacy & Security** and click **Open Anyway** for Aorta, then confirm; or
- Clear the quarantine flag:

```sh
xattr -dr com.apple.quarantine /Applications/Aorta.app
```
