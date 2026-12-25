# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.3.0` (Build `62`)

- 发布时间：`2026-12-25T10:26:51Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.3.0](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.3.0)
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
| [ProxyManager-1.3.0-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.3.0/ProxyManager-1.3.0-arm64.zip) | `arm64` | 25.41 MB | `7300438d4a5d82495b68f0c03bf03f61dc7887df48627d78ec3ad5f451d00d95` |
| [ProxyManager-1.3.0-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.3.0/ProxyManager-1.3.0-arm64.dmg) | `arm64` | 29.61 MB | `9ee5d0c74644e139f3d733866a58144b839579a0cd79314dd0da42b31f4d53a1` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.3.0-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.3.0/proxymanager-1.3.0-linux-amd64.tar.gz) | `linux/amd64` | 3.03 MB | `303a75443feb8f15ed6ed36a2f41b0e86a9987b417c68f58f9d95934635925bd` |
| [proxymanager-1.3.0-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.3.0/proxymanager-1.3.0-linux-arm64.tar.gz) | `linux/arm64` | 2.76 MB | `f967779ab2bc2d2328f11ec65416a3b2d9b9ea4736567ea93a524b534e1a2d4c` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.3.0/xray-darwin-arm64.zip) | `5f26e47488cd2bd8f5a11d439211a4e89c6e0d6a2ad39bf91ef0848dff6c4baf` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.3.0/gost-darwin-arm64.zip) | `cf2f0f0168b07328c1152d7c67523dacfb2be96c7d1149d7bdae33bdb34441c2` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。
