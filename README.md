# Homebrew tap for Mooring

[Mooring](https://github.com/OBL-Y/Mooring) puts your windows back where they were when you dock or undock your laptop.

## Install

```bash
brew tap obl-y/mooring
```

```bash
brew trust obl-y/mooring
```

```bash
brew install --cask obl-y/mooring/mooring
```

Homebrew only loads casks from taps you've trusted, which is what `brew trust` does.

Mooring isn't notarized by Apple yet, so the first time you open it, go to **System Settings › Privacy & Security** and click **Open Anyway**. Then allow Mooring under **Accessibility** so it can move windows.

Mooring updates itself, so `brew upgrade` leaves it alone.

## About this tap

The cask is updated automatically when a new Mooring release is published. Report problems with Mooring itself in the [main repository](https://github.com/OBL-Y/Mooring/issues).
