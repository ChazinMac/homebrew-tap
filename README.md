# Tellie for Homebrew

[Tellie](https://tellieapp.com/?via=mkt-brew) is the Mac teleprompter that lives in the notch, follows your voice, and stays invisible on calls and streams.

```bash
brew tap chazinmac/tap
brew trust chazinmac/tap
brew install --cask tellie
```

`brew trust` is a one-time step that Homebrew 7 and later asks for before it loads any tap outside Homebrew's own. On older Homebrew, skip that line.

Tellie updates itself, so after the first install you never need `brew upgrade` for it. Requires macOS 14 (Sonoma) or later.

To remove it and its settings:

```bash
brew uninstall --zap --cask tellie
```

## Maintainers

Each Tellie release: set `version` and `sha256` in `Casks/tellie.rb` to the new DMG (`shasum -a 256 Tellie-<version>.dmg`). `brew livecheck --cask chazinmac/tap/tellie` reads the Sparkle appcast and shows when it is behind. Source for this cask also lives in [ChazinMac/tellie-dev](https://github.com/ChazinMac/tellie-dev/tree/main/homebrew).
