# didisouzacosta/tap

Homebrew tap for apps by Adriano Souza Costa.

## CleanerXcode

[CleanerXcode](https://github.com/didisouzacosta/CleanerXcode) frees the disk space Xcode leaves behind: DerivedData, caches, archives, device support files and old simulators. Requires macOS 26 or later.

```bash
brew install --cask didisouzacosta/tap/cleanerxcode
```

The app updates itself through Sparkle, so `brew upgrade` is not needed to stay current. To remove it and its caches and preferences:

```bash
brew uninstall --zap --cask cleanerxcode
```
