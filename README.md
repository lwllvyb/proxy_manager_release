# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.4.0` (Build `64`)

- 发布时间：`2026-12-29T11:31:41Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.4.0](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.4.0)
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
| [ProxyManager-1.4.0-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/ProxyManager-1.4.0-arm64.zip) | `arm64` | 37.41 MB | `cc549381a5c06ab5ce9dd18117c359e9d6f8fcf6602046a9a2497858cbebeebf` |
| [ProxyManager-1.4.0-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/ProxyManager-1.4.0-arm64.dmg) | `arm64` | 42.90 MB | `6c481b3d405a51e33905e0e71b055bbad5f5371b4a8eb491b4059c3f3f089dba` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.4.0-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/proxymanager-1.4.0-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `721e66d7e75d0707bb17a3956dc3b19f2cedaa3dabc1ebd38c5addad5116500c` |
| [proxymanager-1.4.0-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/proxymanager-1.4.0-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `230ecce1ef39863aef2a35cba23bf9850e4bfa684053ea08cdde6c319b48f784` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/xray-darwin-arm64.zip) | `22172a7e0b1864a3caf85bae323831baba8704beb9c71fb9f0d6a00d3bfcb40a` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/gost-darwin-arm64.zip) | `f37ded4fbc703fc174765fc9b0475477ee946f06af7d0e156d0eab28ec84bcab` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.0/sing-box-darwin-arm64.zip) | `5d14cf5017402786833ee1984478f69bca17f0ef90a448f30aef5e8495e4ea44` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
