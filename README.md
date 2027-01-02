# ProxyManager Releases

ProxyManager 跨平台（macOS 菜单栏应用 + Linux CLI & 内置 Web 控制台）与内核热更新发布仓库。

## 最新版本：`v1.6.3` (Build `70`)

- 发布时间：`2027-01-02T03:42:51Z`
- macOS 最低系统要求：macOS 14.0+
- Linux 支持架构：`amd64` (x86_64) / `arm64` (aarch64)，静态编译零依赖，内置 Web UI 与 systemd 服务管理
- Release 页面：[v1.6.3](https://github.com/lwllvyb/proxy_manager_release/releases/tag/v1.6.3)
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
| [ProxyManager-1.6.3-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/ProxyManager-1.6.3-arm64.zip) | `arm64` | 37.95 MB | `3cf197feb3becd22907d6d108bf6b93a5c3616e3b3921563a7d0fc907aaac3f6` |
| [ProxyManager-1.6.3-arm64.dmg](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/ProxyManager-1.6.3-arm64.dmg) | `arm64` | 43.51 MB | `6f243b191e9547ab51f1e491f4c5dc2a5ff6a5ceba795fc7230498cc0a9e70fa` |

### Linux 下载产物（CLI + 内置 Web 服务）

| 文件 | 架构 | 大小 | SHA-256 |
| --- | --- | --- | --- |
| [proxymanager-1.6.3-linux-amd64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/proxymanager-1.6.3-linux-amd64.tar.gz) | `linux/amd64` | 3.04 MB | `58117eb28bf6912a8d29c16e15e568d9f05818293d5e20f9fde83f279a30bb54` |
| [proxymanager-1.6.3-linux-arm64.tar.gz](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/proxymanager-1.6.3-linux-arm64.tar.gz) | `linux/arm64` | 2.77 MB | `b26ebdc6039cdf1014ad550ef052dd70bda01eff3b4d9b0991854dad8d2e5322` |

### 内核热更新产物

| 内核 | 版本 | 文件 | SHA-256 |
| --- | --- | --- | --- |
| `xray` | `v26.3.27` | [xray-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/xray-darwin-arm64.zip) | `6489f0e37bbc7e191b8310fe0a407fb9b112efa1408805601f39e3ae34fbc88d` |
| `gost` | `v3.2.6` | [gost-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/gost-darwin-arm64.zip) | `9635f858af5ec3c10fb13dc0c4ce1d650d194a58fc0d81fc0fc46df6226b70ae` |
| `sing-box` | `v1.12.25` | [sing-box-darwin-arm64.zip](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/sing-box-darwin-arm64.zip) | `ec1553cee909e2307daac55c86b33ef4bcd17c33a628fa211d80c7e7e97d13b8` |

### 热更新说明

- **macOS**：ProxyManager 默认指向 `lwllvyb/proxy_manager_release`，在 **设置 → 更新与维护** 中点击 **立即检查** 即可一键热更新并自动恢复运行中的节点与 PAC/系统代理。
- **Linux**：在 Web 控制台 **热升级与维护** 页面点击 **一键热升级并重启**（或执行 `proxymanager update apply`），自动校验 SHA-256、原子替换并通过 systemd 平滑重启恢复运行中节点与 PAC。

### iOS IPA（全能签 / 轻松签 / AltStore / Feather）

在全能签（GBox）中添加一次软件源即可订阅后续所有 iOS 版本：

`https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/ios-source.json`

- 清单：[`ios-source.json`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/ios-source.json)
- 图标：[`icons/proxymanager-ios.png`](https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/icons/proxymanager-ios.png)
- IPA：[`ProxyManager-1.6.3-iOS-arm64-unsigned.ipa`](https://github.com/lwllvyb/proxy_manager_release/releases/download/v1.6.3/ProxyManager-1.6.3-iOS-arm64-unsigned.ipa)
- 未签名 arm64 IPA，需在全能签 / 轻松签 / Feather / AltStore 中签名后安装。

