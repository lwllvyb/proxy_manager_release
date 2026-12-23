# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.2.1` (Build `60`)

- 发布时间：`2026-12-23T12:04:48Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.2.1](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.2.1)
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
| [ProxyManager-1.2.1-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.1/ProxyManager-1.2.1-arm64.zip) | `arm64` | 25.25 MB | `23fc7d1435e8b9ca014a644fa24c6011c63601e02f4e00d42ad5aa5a73898b70` |
| [ProxyManager-1.2.1-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.1/ProxyManager-1.2.1-arm64.dmg) | `arm64` | 29.56 MB | `e07376d5ad299347d8e2dea608d260aeb385fa27f7ddf90dff458c361d39dbac` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.2.1-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.1/proxymanager-1.2.1-linux-amd64.tar.gz) | `linux/amd64` | 3.03 MB | `b25286bc0a434f2752256bb4e45934a69f9e6cf97147e6cac79cc3f5925cbf7a` |
| [proxymanager-1.2.1-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.1/proxymanager-1.2.1-linux-arm64.tar.gz) | `linux/arm64` | 2.76 MB | `627cb7c363ff718149487a4ce21c7b500b8a3607077c37c821aa64702dc06116` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.1/xray-darwin-arm64.zip) | `a7f0362bd175b366db9313d53040a7fa2c726d4787214d9a1528c04e6044fd3f` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.2.1/gost-darwin-arm64.zip) | `aab729e0633a6a867dc40c736b530986484abf093f55d04f9c778c1dd582738f` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
