# ProxyManager Releases

ProxyManager macOS 应用与内核热更新发布仓库。

## 最新版本：`v1.0.3` (Build `56`)

- 发布时间：`2026-12-21T04:09:03Z`
- 最低系统要求：macOS 14.0+
- Release 页面：[v1.0.3](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.0.3)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.0.3-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.3/ProxyManager-1.0.3-arm64.zip) | `arm64` | 25.17 MB | `bf781427925fbd7bc9bd238b49b1664508b700e709d1ea0e66925bcbdfc8d475` |
| [ProxyManager-1.0.3-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.3/ProxyManager-1.0.3-arm64.dmg) | `arm64` | 29.38 MB | `d8109abdfc0e5ec53c70c7b72901c6bce905bc4e044a1426a723767131229bea` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.3/xray-darwin-arm64.zip) | `9530bc72ae63e22248fd64dd0409095e0d270887015c01bec487659497f4bcfa` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.3/gost-darwin-arm64.zip) | `47bf01c4c6934c702fcb5d5b77028ac42754e5cdecb2c2772f1f76d5eb5753cb` |

### 应用内热更新配置

ProxyManager 默认使用 `lwllvyb/proxy_manager_release` 作为热更新仓库，打开 **设置 → 系统与更新** 点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
