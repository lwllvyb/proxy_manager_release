# ProxyManager Releases

ProxyManager macOS 应用与内核热更新发布仓库。

## 最新版本：`v1.0.1` (Build `53`)

- 发布时间：`2026-12-21T02:56:32Z`
- 最低系统要求：macOS 14.0+
- Release 页面：[v1.0.1](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.0.1)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.0.1-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/ProxyManager-1.0.1-arm64.zip) | `arm64` | 25.04 MB | `ca22b768f2c63fdad77e2ba63e87c494e3a367d0edfe3be1a3c6c3d041dc4151` |
| [ProxyManager-1.0.1-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/ProxyManager-1.0.1-arm64.dmg) | `arm64` | 29.16 MB | `248db71606612822ed247c421fc2f23730ceaad1f2ffae5e1c04933d9b940a0e` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/xray-darwin-arm64.zip) | `1f6c5fe9726e52ed09c992b484298a169d4999b33c0f457fef94ca3300dd2226` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/gost-darwin-arm64.zip) | `4d74941454997575ef75f8f64cc80f4c0448d194888e344327388c589a8e1517` |

### 应用内热更新配置

ProxyManager 默认使用 `lwllvyb/proxy_manager_release` 作为热更新仓库，打开 **设置 → 系统与更新** 点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
