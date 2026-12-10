# homebrew-personal

Personal Homebrew tap for casks maintained by [Melieahs](https://github.com/Melieahs).

## Install

```sh
brew tap Melieahs/personal
brew trust Melieahs/personal   # Homebrew 7 requires trusting third-party taps
brew install --cask chrome-discrete-gpu
```

When `Google Chrome.app` already exists, the cask replaces it:

```sh
brew install --cask --force chrome-discrete-gpu
```

## Casks

| Cask | Version | Notes |
| --- | --- | --- |
| `chrome-discrete-gpu` | 158.0.8127.108 | Repacked Chrome that forces the discrete GPU. Replaces `/Applications/Google Chrome.app`, shares the existing profile, automatic updates disabled. |

Artifacts are published as GitHub Release assets; each cask pins the SHA-256.

## Restore upstream Chrome

```sh
brew uninstall --cask chrome-discrete-gpu
brew install --cask google-chrome
```

Your Chrome profile under `~/Library/Application Support/Google/Chrome` is not touched.

## Layout

```
Casks/c/<token>.rb     # Homebrew casks
archive/               # retired mup source files (reference only)
```

## History

This repository was formerly `mup-personal`, a package source for the mup package
manager. mup is no longer maintained, so the repository is now a Homebrew cask tap.
The old source files are kept under `archive/`.
