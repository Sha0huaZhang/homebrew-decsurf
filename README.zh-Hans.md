# homebrew-decsurf

[English](./README.md) · **简体中文**

[Decsurf](https://github.com/Sha0huaZhang/Decsurf) 的 Homebrew tap —— 台风路径模拟器，
复刻福建省海洋预报台「台风路径」网页的发烧友自建工具。

```sh
brew tap sha0huazhang/decsurf
brew trust sha0huazhang/decsurf
brew install --cask decsurf
```

`brew trust` 这一步从 Homebrew 7 起是必需的：第三方 tap 的 cask 在信任之前会被拒绝加载。

升级：

```sh
brew upgrade --cask decsurf
```

装的是 [Release](https://github.com/Sha0huaZhang/Decsurf/releases) 里的 `Decsurf-<版本>-arm64.dmg`（Apple Silicon）
或 `Decsurf-<版本>-amd64.dmg`（Intel），macOS 13 Ventura 及以上（由 Electron 的最低系统版本决定）。

dmg 是 ad-hoc 签名、未公证的，首次打开若被 Gatekeeper 拦下，右键 →「打开」，或：

```sh
xattr -dr com.apple.quarantine "/Applications/Decsurf.app"
```

卸载并清掉本地数据（台风库在 `~/Library/Application Support/decsurf`）：

```sh
brew uninstall --cask decsurf
brew uninstall --zap --cask decsurf
```

Windows / Linux / iOS 不走 Homebrew，直接到
[Releases](https://github.com/Sha0huaZhang/Decsurf/releases) 下载 `.exe` / `.AppImage` / `.deb` / `.ipa`。
