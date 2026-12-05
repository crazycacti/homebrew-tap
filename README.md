# crazycacti/tap

Homebrew casks for crazycacti's Mac apps.

## Apps

- [Parcel](https://github.com/crazycacti/parcel-for-mac) (`parcel`): every pending update on your Mac in one menu bar panel, installed in the background.

## Install

```bash
brew install --cask crazycacti/tap/parcel
```

Installing by the full name taps this repo for you. Homebrew asks you to trust apps from taps outside its own; trust just the app you install:

```bash
brew trust --cask crazycacti/tap/parcel
```

## Update and remove

```bash
brew upgrade --cask crazycacti/tap/parcel
brew uninstall --cask crazycacti/tap/parcel
```

Add `--zap` to `uninstall` to also remove the app's settings and caches. To remove the tap itself, run `brew untap crazycacti/tap`.

## Brewfile

```ruby
tap "crazycacti/tap"
cask "crazycacti/tap/parcel"
```

## Problems

Report a problem with an app in that app's repository. Report problems installing or updating through Homebrew [here](https://github.com/crazycacti/homebrew-tap/issues).
