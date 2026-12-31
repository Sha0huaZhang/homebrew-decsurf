# 由发布流程维护：dmg 由 CI 产出并挂在 GitHub Release 上，升版本时改 version 与两个 sha256
# （sha256 取 `gh api repos/Sha0huaZhang/Decsurf/releases/tags/v<version>` 里对应 dmg 的 digest）。
cask "decsurf" do
  version "0.1.1"

  on_arm do
    sha256 "86ffbcdf6f4f12653355b312d1a09b0937d4dfd3a8dc26e08c6534abed6f26cb"
    url "https://github.com/Sha0huaZhang/Decsurf/releases/download/v#{version}/Decsurf-#{version}-arm64.dmg"
  end

  on_intel do
    sha256 "4cee6d6d5f41a1da7e6ae8aaf2cee578dbe4427560930fdc3c13dab3cb8bdfdc"
    url "https://github.com/Sha0huaZhang/Decsurf/releases/download/v#{version}/Decsurf-#{version}-amd64.dmg"
  end

  name "Decsurf"
  desc "Typhoon track simulator — a fan-made replica of the Fujian Marine Forecast Station's typhoon path map"
  homepage "https://github.com/Sha0huaZhang/Decsurf"

  depends_on macos: :ventura

  app "Decsurf.app"

  caveats <<~EOS
    Decsurf 是 ad-hoc 签名、未公证的包，首次打开若被 Gatekeeper 拦下，
    请右键 →「打开」，或执行：
      xattr -dr com.apple.quarantine "#{appdir}/Decsurf.app"

    纯属虚构，仅供娱乐，切勿用于任何实际气象预报、防灾决策或应急指挥。
  EOS

  zap trash: [
    "~/Library/Application Support/decsurf",
    "~/Library/Caches/decsurf",
    "~/Library/Preferences/com.shaohuazhang.decsurf.plist",
    "~/Library/Saved Application State/com.shaohuazhang.decsurf.savedState",
  ]
end
