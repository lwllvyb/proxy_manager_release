# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.5.0` (Build `66`)

- 发布时间：`2027-01-01T15:33:26Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.5.0](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.5.0)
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
| [ProxyManager-1.5.0-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/ProxyManager-1.5.0-arm64.zip) | `arm64` | 37.74 MB | `cc2f0cb55ff7d4ed36e9c00abbce1e0c7f702a73a0a6557d4bd849dd56905200` |
| [ProxyManager-1.5.0-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/ProxyManager-1.5.0-arm64.dmg) | `arm64` | 43.33 MB | `7ac3902ba8ff14f9e24dc9c1593e715737f8b9f2a5e7459cabee0894baed60e5` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.5.0-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/proxymanager-1.5.0-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `8d019d91cf9b94b1d12ab50aa426ce747d9e4e3d443a134cf06b94ff5b3fcd46` |
| [proxymanager-1.5.0-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/proxymanager-1.5.0-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `a958d4247a0748f24f2c430674018ae1f01bfc4ec8ff58e038fc7a8651ee5ab5` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/xray-darwin-arm64.zip) | `216f1e316f87103f86530c1471e9ad434de9c0361128d4581720007611b6c2a3` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/gost-darwin-arm64.zip) | `ca0c672f676449d14b0bb0db68a4770de4512b6fe0a5a0a382d5dc20ba42ee80` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.5.0/sing-box-darwin-arm64.zip) | `0cc7898e2f2e3e9b4fe37ce36e1fca314e8237cdfae51b03196eb2614b3f44cf` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
