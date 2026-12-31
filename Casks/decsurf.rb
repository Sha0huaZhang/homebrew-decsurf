# 由发布流程维护：dmg 由 CI 产出并挂在 GitHub Release 上，升版本时改 version 与 sha256
# （sha256 取 `gh api repos/Sha0huaZhang/Decsurf/releases/tags/v<version>` 里 dmg 的 digest）。
cask "decsurf" do
  version "0.1.0"
  sha256 "9b60d7d9b9e7e5cbb05d67dd65a149713b586fb9b129a1aa35029a2799d76c59"

  url "https://github.com/Sha0huaZhang/Decsurf/releases/download/v#{version}/Decsurf-#{version}.dmg"
  name "Decsurf"
  desc "Typhoon track simulator — a fan-made replica of the Fujian Marine Forecast Station's typhoon path map"
  homepage "https://github.com/Sha0huaZhang/Decsurf"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
