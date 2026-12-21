# ProxyManager Releases

ProxyManager macOS 应用与内核热更新发布仓库。

## 最新版本：`v1.0.4` (Build `57`)

- 发布时间：`2026-12-21T04:13:57Z`
- 最低系统要求：macOS 14.0+
- Release 页面：[v1.0.4](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.0.4)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.0.4-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.4/ProxyManager-1.0.4-arm64.zip) | `arm64` | 25.18 MB | `3b0085ad9cc2a30e7bb780d8da25aef0abe13e2bc6aa2b13a9acbf9af3cfcbc5` |
| [ProxyManager-1.0.4-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.4/ProxyManager-1.0.4-arm64.dmg) | `arm64` | 29.36 MB | `98b050e2c47d5d6c090d5ad76f2d00dc6b7a09e682c514d3bc3bdbfbf7230e3b` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.4/xray-darwin-arm64.zip) | `19090683d3656df4872895c39ed98adc4252911d7e252fbfbc776fd5df6a7544` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.0.4/gost-darwin-arm64.zip) | `46dba3ebb6c0f0e3f1a492ad4df33007c4b22ef138873e1b7c69f16feef05623` |

### 应用内热更新配置

ProxyManager 默认使用 `lwllvyb/proxy_manager_release` 作为热更新仓库，打开 **设置 → 系统与更新** 点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
