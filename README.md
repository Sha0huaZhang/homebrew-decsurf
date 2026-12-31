# homebrew-decsurf

**English** · [简体中文](./README.zh-Hans.md)

Homebrew tap for [Decsurf](https://github.com/Sha0huaZhang/Decsurf) — a typhoon track simulator,
a fan-made replica of the Fujian Marine Forecast Station's typhoon path map.

```sh
brew tap sha0huazhang/decsurf
brew trust sha0huazhang/decsurf
brew install --cask decsurf
```

`brew trust` is required since Homebrew 7: casks from a third-party tap are refused until that tap
is trusted.

Upgrade:

```sh
brew upgrade --cask decsurf
```

The cask installs `Decsurf-<version>-arm64.dmg` or `Decsurf-<version>-amd64.dmg` from
[Releases](https://github.com/Sha0huaZhang/Decsurf/releases) depending on your Mac. macOS 13 Ventura
or newer (Electron's minimum).

The dmg is ad-hoc signed and not notarized, so Gatekeeper blocks the first launch. Either
right-click → Open, or run:

```sh
xattr -dr com.apple.quarantine "/Applications/Decsurf.app"
```

Uninstall, optionally wiping the local typhoon library
(`~/Library/Application Support/decsurf`):

```sh
brew uninstall --cask decsurf
brew uninstall --zap --cask decsurf
```

Windows / Linux / iOS do not go through Homebrew — grab `.exe` / `.AppImage` / `.deb` / `.ipa`
from [Releases](https://github.com/Sha0huaZhang/Decsurf/releases).
