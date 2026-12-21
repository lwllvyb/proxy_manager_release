# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.2.0` (Build `59`)

- 发布时间：`2026-12-21T14:25:11Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.2.0](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.2.0)
- 热更新清单：[`latest.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/latest.json)

### Linux 一键安装与配置开机自启服务

```bash
curl -fsSL https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/install_linux.sh | sudo bash
```

可选参数（自定义 Web 监听地址与访问令牌）：

```bash
curl -fsSL https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/install_linux.sh | sudo bash -s -- --web-addr 0.0.0.0:9090 --token "your-secret"
```

安装后即可通过 `http://<服务器IP>:9090/` 打开 Web 控制台进行节点、订阅、PAC 与在线热升级管理，或使用 `proxymanager status|list|add|start|pac|update` 命令行操作；服务已注册 systemd 并默认开机自动恢复节点与 PAC。

### macOS 下载产物

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [ProxyManager-1.2.0-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.0/ProxyManager-1.2.0-arm64.zip) | `arm64` | 25.27 MB | `9e6f245dcd17b6d2a1bd84919ec9f690de0bccb40535e42c0f1e99088f238a0c` |
| [ProxyManager-1.2.0-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.0/ProxyManager-1.2.0-arm64.dmg) | `arm64` | 29.54 MB | `808abecc3bebd0ad1695397e24801c6dbdd5f727399d89937277e6026b682474` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.2.0-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.0/proxymanager-1.2.0-linux-amd64.tar.gz) | `linux/amd64` | 3.03 MB | `fc70a9d1150177a61e81633e3f9bce8bb6ced6037279b202efd23ae35161ef1c` |
| [proxymanager-1.2.0-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.0/proxymanager-1.2.0-linux-arm64.tar.gz) | `linux/arm64` | 2.76 MB | `0a0cf9e10c16fcb7f6d28972d99e8521cdbc7f005d3d65ac000a5239f749b4df` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.0/xray-darwin-arm64.zip) | `bbc504ce7961bbabab0ebc0af580e732a73db72590fc02305edad5420bec663a` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.0/gost-darwin-arm64.zip) | `a9a1173620276163b6256409fd49421c6b872643cf13938b8afef3567a4de201` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
