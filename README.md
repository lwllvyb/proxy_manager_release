# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.6.0` (Build `67`)

- 发布时间：`2027-01-01T16:18:40Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.6.0](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.6.0)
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
| [ProxyManager-1.6.0-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/ProxyManager-1.6.0-arm64.zip) | `arm64` | 37.79 MB | `b48b1bacae9b03fd7ae212406a81bea220b25bb653e238549fa15197055f6ed3` |
| [ProxyManager-1.6.0-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/ProxyManager-1.6.0-arm64.dmg) | `arm64` | 43.27 MB | `e02b090cf82a0ce1d4b1cbf9af902bb03848a0a5045d954e64955faa3a2aa6c9` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.6.0-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/proxymanager-1.6.0-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `8e7833386262d8624a3856e8047cc84b618fed9905e1b1dc92a99d9cd06e8a6b` |
| [proxymanager-1.6.0-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/proxymanager-1.6.0-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `53393ee1b7ccbe1efded7120cc926716599922467cc173c98da2163938c5f315` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/xray-darwin-arm64.zip) | `a892e0e312520955278eb4a19d17507a71e05dc13ba943fdbcafa84e6b35efa3` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/gost-darwin-arm64.zip) | `9ea73134add16690e9fd7cb52b1eb3235d3a8176309e9a26f3de7598dc1722be` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.0/sing-box-darwin-arm64.zip) | `ab62120519d80873dde284c69efa4a1a8012f667a9ebaf0c899a414f96a1f2d4` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
