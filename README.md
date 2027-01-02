# Homebrew Tap for Tarmac (frozen)

This tap gets no new versions of [Tarmac](https://github.com/pingeplin/tarmac).

- **New install:** download the `.dmg` from the
  [latest release](https://github.com/pingeplin/tarmac/releases/latest) and drag
  Tarmac onto the Applications folder.
- **Installed with Homebrew, 0.29.0 or later:** nothing to do. Tarmac updates
  itself: choose *Tarmac ▸ Check for Updates…*.
- **Installed with Homebrew, older than 0.29.0:** upgrade one last time.

  ```sh
  brew update
  brew trust pingeplin/tarmac   # only if Homebrew skips the tap
  brew upgrade pingeplin/tarmac/tarmac
  ```

`brew uninstall` removes the app itself. Your boards stay unless you add `--zap`.
