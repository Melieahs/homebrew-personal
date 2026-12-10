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
| `feschber-lan-mouse` | 0.11.0 | Lan Mouse, mouse/keyboard sharing over the LAN (Intel). |
| `ghostty-tb` | 1.4.1-touchbar | Personal Ghostty build with Touch Bar support. Conflicts with the `ghostty` cask. |
| `mup-gen` | 0.2.5 | Last published mup manifest generator; mup itself is discontinued. |
| `notadep-smartdock` | 2.1.0 | SmartDock, hides the Dock for filled or tiled windows. |
| `notchbox` | 1.1.75 | NotchBox, a notch utility with music, calendar, reminders and a camera mirror (universal, unsigned). |
| `wiliwili` | 1.6.0 | Third-party Bilibili client (Intel). |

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
