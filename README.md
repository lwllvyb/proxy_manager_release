# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.4.1` (Build `65`)

- 发布时间：`2026-12-29T11:38:18Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.4.1](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.4.1)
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
| [ProxyManager-1.4.1-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/ProxyManager-1.4.1-arm64.zip) | `arm64` | 37.42 MB | `b294daa9d7fcd77361ecbf7c7bb51ed4b017db25b9b28940d90d4bc620118f11` |
| [ProxyManager-1.4.1-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/ProxyManager-1.4.1-arm64.dmg) | `arm64` | 42.89 MB | `0e01df8bd41a73e6ba9172c3225d1ea84742ed727cecf064e3969c31111cb358` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.4.1-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/proxymanager-1.4.1-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `6b1c7c674e6effe75278f013a52f47d37f5bd5904ed69024eff171c8ba5d8b40` |
| [proxymanager-1.4.1-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/proxymanager-1.4.1-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `ab16cf234dd2167dec8f8b2bbd52ec3a306bfa4af83d6fc8680e50571f4598f5` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/xray-darwin-arm64.zip) | `3b8f8c365bfe772e3e2c1909634c651217a4caa3d335fb463a7c3f68378043d7` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/gost-darwin-arm64.zip) | `4a5416d6ffca3a2b24db98f006087eed19b20bcc77eeb16b1cecb2d8c6eaf24b` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.4.1/sing-box-darwin-arm64.zip) | `1be120874d163585f5f50ecfa8909330f6059d4a0fad1c085358fbcd46b26dfa` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
