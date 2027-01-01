# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.6.1` (Build `68`)

- 发布时间：`2027-01-01T17:09:53Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.6.1](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.6.1)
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
| [ProxyManager-1.6.1-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/ProxyManager-1.6.1-arm64.zip) | `arm64` | 37.90 MB | `b852f7da7268fdd8a9999905f5c203f3cf37a28ca237858428fa4a2f88b9e219` |
| [ProxyManager-1.6.1-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/ProxyManager-1.6.1-arm64.dmg) | `arm64` | 43.29 MB | `590c473074cd3f7bbee2dd0c1724c9b6933aca03aec282a386894f3767aed85c` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.6.1-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/proxymanager-1.6.1-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `e4081de799c85df6151378356effb41a4127d9c6caaaf5400f2e38647f755a4c` |
| [proxymanager-1.6.1-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/proxymanager-1.6.1-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `06afcca911a33f6cf5483d1ab7843798e282a9a5a1370f8a95a5527c37f498f2` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/xray-darwin-arm64.zip) | `15620477d74710a131f396270afc86a6728ac0f87d3cd6683cac98954cfca5f1` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/gost-darwin-arm64.zip) | `debd758df9b61627c95a80b495275836460cff10f97a05e38cc436b585e6180d` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.1/sing-box-darwin-arm64.zip) | `dbb1a30aa15bb7ced41b62313c78c4eb645815cbdead1a7419ce16e306474644` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
