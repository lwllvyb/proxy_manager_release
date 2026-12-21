# ProxyManager Releases

ProxyManager macOS 应用与内核热更新发布仓库。

## 最新版本：`v1.1.0` (Build `58`)

- 发布时间：`2026-12-21T04:21:34Z`
- 最低系统要求：macOS 14.0+
- Release 页面：[v1.1.0](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.1.0)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.1.0-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.1.0/ProxyManager-1.1.0-arm64.zip) | `arm64` | 25.27 MB | `4e91a4643866ae07a2bd40c4d700fd62361c2fa9b14cecd96b225d27425e5b0e` |
| [ProxyManager-1.1.0-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.1.0/ProxyManager-1.1.0-arm64.dmg) | `arm64` | 29.59 MB | `dd244d4274ed00dea5f4968312838a1b31a0ffcc2cec4b14d6b8fe5bd8eb7405` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.1.0/xray-darwin-arm64.zip) | `4b1177f1ade60b0afdf60cace3e022ebe311dbe5a2121e4224ceb9f5f96a9ce1` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.1.0/gost-darwin-arm64.zip) | `6d124839f34a9fd9a877e1f91a735749338516f25622d4547ffef6f8432e8d6f` |

### 应用内热更新配置

ProxyManager 默认使用 `lwllvyb/proxy_manager_release` 作为热更新仓库，打开 **设置 → 系统与更新** 点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
