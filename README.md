# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.2.2` (Build `61`)

- 发布时间：`2026-12-25T10:20:40Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.2.2](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.2.2)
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
| [ProxyManager-1.2.2-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.2/ProxyManager-1.2.2-arm64.zip) | `arm64` | 25.39 MB | `66cb865dd975e4be36e1938ea7e632002491d603d1962517c7bb50ce41858338` |
| [ProxyManager-1.2.2-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.2/ProxyManager-1.2.2-arm64.dmg) | `arm64` | 29.61 MB | `4cd59a88eaab4e83887c9967e3072c40d1c43a6717f769a5d3c663e4feb399ef` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.2.2-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.2/proxymanager-1.2.2-linux-amd64.tar.gz) | `linux/amd64` | 3.03 MB | `f55fdce6d6192aebe290e6b00635eef6e7199ae93f4eda2c53d10d1eab3bafdd` |
| [proxymanager-1.2.2-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.2/proxymanager-1.2.2-linux-arm64.tar.gz) | `linux/arm64` | 2.76 MB | `56aa0a052b43b61722db6001936162c3e3c709791d9cd8fa1d01b4a527a34439` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.2/xray-darwin-arm64.zip) | `48dc5d1169614f5765c4bf2c3c0aebc847754d0e4839e6c1562458d2aa4fc590` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.2/gost-darwin-arm64.zip) | `b43c1bc96fc8411b61bb16c191f65631294a174a0a1145c68ad51bbe3b084814` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
