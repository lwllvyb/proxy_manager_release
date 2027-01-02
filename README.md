# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.6.2` (Build `69`)

- 发布时间：`2027-01-02T01:41:24Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.6.2](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.6.2)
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
| [ProxyManager-1.6.2-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/ProxyManager-1.6.2-arm64.zip) | `arm64` | 38.03 MB | `03b414ffa91593af878ee9576f07012211c131bd0a974c04e9d7cd5bb4a3fe3b` |
| [ProxyManager-1.6.2-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/ProxyManager-1.6.2-arm64.dmg) | `arm64` | 43.50 MB | `42341aab3c719c3725c2e6009575cb82d34066bafcfd4578df20261edcb50eb6` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.6.2-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/proxymanager-1.6.2-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `0257a1ce0c8f1b8d77113cf44a60efe2412af33361d2f96e42ada4d7bbac8115` |
| [proxymanager-1.6.2-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/proxymanager-1.6.2-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `79055134037d3fb0126005bff3068f0cfb323028115f551d569d6c4579a9460f` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/xray-darwin-arm64.zip) | `03d4c9e5556d264dec360178a5aaabc658e993127b9291e479f2d0980e728587` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/gost-darwin-arm64.zip) | `2530c3d272e50b1c63caa4f93391258edc36a83dac40aea277d5588fd0bb5ea7` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.2/sing-box-darwin-arm64.zip) | `fe849e3b632483404419364f6e1cbcb321bf6b0ed64c76a539d4ccc921ca8b58` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
