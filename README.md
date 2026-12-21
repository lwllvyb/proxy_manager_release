# ProxyManager Releases

ProxyManager macOS 应用与内核热更新发布仓库。

## 最新版本：`v1.0.2` (Build `55`)

- 发布时间：`2026-12-21T04:01:56Z`
- 最低系统要求：macOS 14.0+
- Release 页面：[v1.0.2](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.0.2)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.0.2-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.2/ProxyManager-1.0.2-arm64.zip) | `arm64` | 25.11 MB | `82d488907aea6bed125cc3ef175b21c782f973c13df30d6fcc48198961f95949` |
| [ProxyManager-1.0.2-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.2/ProxyManager-1.0.2-arm64.dmg) | `arm64` | 29.47 MB | `c36d46399aafd7113c2d2b2d20d04580427c65abe4f61ee4c139d7dce73f6ae2` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.2/xray-darwin-arm64.zip) | `b592201e4e5163584da70833f4d522d27309688b50401eb81917ba7387695f3d` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.2/gost-darwin-arm64.zip) | `f5fca35982c397e5aaab80a8836db2705f6223719f308c3347f5861e61614486` |

### 应用内热更新配置

ProxyManager 默认使用 `lwllvyb/proxy_manager_release` 作为热更新仓库，打开 **设置 → 系统与更新** 点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
