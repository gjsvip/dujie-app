# 渡劫博客 · 多端客户端

> 把好奇心变成代码，把踩坑写成路标。

基于 [PakePlus](https://github.com/Sjj1024/PakePlus) 与 Tauri 的 WebView 套壳方案，把 [blog.dujie.cc](https://blog.dujie.cc/) 打包成各平台原生客户端。**套壳跟随网站更新**，博客改版后无需重新打包。

## 下载

| 平台 | 格式 | 仓库 / Release | 状态 |
|---|---|---|---|
| Android | `.apk` | [dujie-blog-android](https://github.com/gjsvip/dujie-blog-android/releases) | ✅ 已发布 |
| iOS | `.ipa`（未签名） | [dujie-blog-ios](https://github.com/gjsvip/dujie-blog-ios/releases) | ✅ 已发布 |
| Windows | `.exe` / `.msi` | [dujie-blog-desktop](https://github.com/gjsvip/dujie-blog-desktop/releases) | ✅ 已发布 |
| Linux | `.deb` / `.AppImage` / `.rpm` | [dujie-blog-desktop](https://github.com/gjsvip/dujie-blog-desktop/releases) | ✅ 已发布 |
| macOS | `.dmg` | [dujie-blog-desktop](https://github.com/gjsvip/dujie-blog-desktop/releases) | ✅ 已发布 |
| HarmonyOS NEXT | 工程源码（HAP 需 DevEco 编译） | [dujie-blog-harmony](https://github.com/gjsvip/dujie-blog-harmony) | ✅ 工程就绪 |

## 安装说明

- **Android**：下载 `.apk` 直接安装（首次需允许「安装未知来源应用」）。
- **iOS**：`.ipa` 未签名，个人测试用 AltStore / Sideloadly 自签安装；上架 App Store 需自有开发者证书重签。
- **Windows / Linux / macOS**：按平台安装包常规安装。
- **HarmonyOS NEXT**：Linux 无法编译 HAP，clone 工程用 DevEco Studio（Windows/macOS）打开编译。

## 说明

这些客户端本质是 WebView 套壳，加载线上博客，需要联网。核心价值是独立窗口、隐藏地址栏、避免浏览器标签杂乱。

## Gitee 镜像

Gitee 仓库作为 GitHub 的镜像，见 `scripts/sync-to-gitee.sh`。需要在环境中配置 `GITEE_TOKEN` 后执行一键同步。

## 许可

MIT。博客内容版权归渡劫所有。
