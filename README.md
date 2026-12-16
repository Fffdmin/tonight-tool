# 今晚小工具 · iOS 示例工程

昨晚那个网页小工具的原生 SwiftUI 版：呼吸放松、专注计时、随机灵感、睡眠周期。
它同时是一个最小但完整的「开发 → 云端编译」样板。

## 结构

- `TonightTool/Sources/` — SwiftUI 源码（`TonightToolApp.swift` + `ContentView.swift`）
- `project.yml` — XcodeGen 工程描述（不用手维护 `.xcodeproj`）
- `.github/workflows/ios-build.yml` — GitHub Actions 云端 Mac 编译流水线

## 路线 A：先验证能编译（不需要开发者账号）

1. 在 GitHub 新建一个仓库，把本文件夹全部文件推上去（包括隐藏的 `.github`）。
2. 打开仓库的 **Actions** 页，`iOS Build` 会在云端 Mac 上自动跑：
   安装 XcodeGen → 生成工程 → 用 Xcode 编译模拟器版（免签名）。
3. 绿勾 = 代码和流水线都通了。这一步不产生能装到真机的 IPA。

## 路线 B：装到自己的 iPhone

- **有 Mac**：`brew install xcodegen && xcodegen generate`，用 Xcode 打开
  `TonightTool.xcodeproj`，Signing 里选你的免费 Apple ID，选你的 iPhone 直接 Run。
  免费签名 7 天过期，重跑一次即可。
- **没 Mac / 想发 TestFlight**：需要 Apple Developer 账号（$99/年）。
  把证书（.p12）和描述文件放进 GitHub Secrets，再给流水线加 archive + export 步骤，
  云端即可产出签名 IPA 并上传 TestFlight。密钥不要发到聊天里。

## 改成你自己的 App

把 `ContentView.swift` 换成你的界面，改 `project.yml` 里的
`PRODUCT_BUNDLE_IDENTIFIER`（换成你自己的反域名）和显示名即可。
想要我直接按你的想法改，告诉我想做什么就行。
