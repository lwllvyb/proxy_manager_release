# ProxyManager Releases

ProxyManager macOS 应用与内核热更新发布仓库。

## 最新版本：`v1.0.1` (Build `53`)

- 发布时间：`2026-12-21T02:54:47Z`
- 最低系统要求：macOS 14.0+
- Release 页面：[v1.0.1](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.0.1)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.0.1-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/ProxyManager-1.0.1-arm64.zip) | `arm64` | 25.04 MB | `8fe5a9d24c2f76e2086723df689ef9f4fd2abf52562f830e4c450d8d6804581e` |
| [ProxyManager-1.0.1-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/ProxyManager-1.0.1-arm64.dmg) | `arm64` | 29.16 MB | `43e99bf3a93607ee922b3d724f802478fb4904dfff6defdd6cb298642b91fc5c` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/xray-darwin-arm64.zip) | `b31d38721cad63df40f6b3c42028c8a61b9459c080e381314263f1a9f4f02bf8` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.1/gost-darwin-arm64.zip) | `8dfd866b8739caab4290b082a1db4a4622c543e226908a4e972c8e3aa9f1a9a1` |

### 应用内热更新配置

ProxyManager 默认使用 `lwllvyb/proxy_manager_release` 作为热更新仓库，打开 **设置 → 系统与更新** 点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
