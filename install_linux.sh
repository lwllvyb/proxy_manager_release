#!/usr/bin/env bash
set -euo pipefail

# ProxyManager Linux One-Click Installer & systemd Service Configurator
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/install_linux.sh | sudo bash
#   curl -fsSL https://raw.githubusercontent.com/lwllvyb/proxy_manager_release/main/install_linux.sh | sudo bash -s -- --web-addr 0.0.0.0:9090 --token mysecret

REPO="${PROXYMANAGER_RELEASE_REPO:-lwllvyb/proxy_manager_release}"
TARGET_VERSION="${PROXYMANAGER_VERSION:-}"
WEB_ADDR="${PROXYMANAGER_WEB_ADDR:-0.0.0.0:9090}"
WEB_TOKEN="${PROXYMANAGER_WEB_TOKEN:-}"
DATA_DIR="${PROXYMANAGER_DATA_DIR:-/var/lib/proxymanager}"
BIN_PATH="/usr/local/bin/proxymanager"
ENV_FILE="/etc/proxymanager/env"
UNIT_FILE="/etc/systemd/system/proxymanager.service"

INSTALL_CORES=1
INSTALL_SERVICE=1
UNINSTALL=0
PURGE=0
EXPLICIT_WEB_ADDR=0
EXPLICIT_TOKEN=0
EXPLICIT_DATA_DIR=0

usage() {
    cat <<'EOF'
ProxyManager Linux 一键安装与服务配置脚本

用法:
  install_linux.sh [选项]

选项:
  --version <X.Y.Z>     安装指定版本（默认安装 latest.json 最新稳定版）
  --repo <owner/repo>   发布仓库（默认: lwllvyb/proxy_manager_release）
  --web-addr <addr>     Web 控制台监听地址（默认: 0.0.0.0:9090）
  --token <token>       Web/API 访问令牌（可选，留空不启用登录鉴权）
  --data-dir <path>     数据与内核目录（默认: /var/lib/proxymanager）
  --no-cores            跳过自动安装 Linux xray/gost 内核（可稍后在 Web UI 一键安装）
  --no-service          仅安装二进制，不配置 systemd 开机自启服务
  --uninstall           卸载 systemd 服务与二进制（保留数据目录）
  --purge               配合 --uninstall 同时删除配置与数据目录
  -h, --help            显示帮助
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --version)
            TARGET_VERSION="${2#v}"
            shift 2
            ;;
        --repo)
            REPO="$2"
            shift 2
            ;;
        --web-addr)
            WEB_ADDR="$2"
            EXPLICIT_WEB_ADDR=1
            shift 2
            ;;
        --token)
            WEB_TOKEN="$2"
            EXPLICIT_TOKEN=1
            shift 2
            ;;
        --data-dir)
            DATA_DIR="$2"
            EXPLICIT_DATA_DIR=1
            shift 2
            ;;
        --no-cores)
            INSTALL_CORES=0
            shift
            ;;
        --no-service)
            INSTALL_SERVICE=0
            shift
            ;;
        --uninstall)
            UNINSTALL=1
            shift
            ;;
        --purge)
            PURGE=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "ERROR: 未知参数: $1" >&2
            usage >&2
            exit 2
            ;;
    esac
done

log() { echo -e "\033[1;36m==>\033[0m $*"; }
ok()  { echo -e "\033[1;32m ✓ \033[0m $*"; }
warn(){ echo -e "\033[1;33m ! \033[0m $*" >&2; }
err() { echo -e "\033[1;31m ✗ \033[0m $*" >&2; exit 1; }

if [[ "$(uname -s)" != "Linux" ]]; then
    err "此一键安装脚本仅支持 Linux（当前系统: $(uname -s)）。macOS 请直接下载 ProxyManager.dmg / .zip。"
fi

if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
    err "请使用 root 或 sudo 运行此安装脚本（例如: curl -fsSL ... | sudo bash）。"
fi

if [[ "$UNINSTALL" -eq 1 ]]; then
    log "正在卸载 ProxyManager Linux 服务..."
    if command -v systemctl >/dev/null 2>&1; then
        systemctl disable --now proxymanager.service >/dev/null 2>&1 || true
        rm -f "$UNIT_FILE"
        systemctl daemon-reload >/dev/null 2>&1 || true
    fi
    rm -f "$BIN_PATH" "${BIN_PATH}.bak" "${BIN_PATH}.new"
    if [[ "$PURGE" -eq 1 ]]; then
        rm -rf /etc/proxymanager "$DATA_DIR"
        ok "已完全卸载 ProxyManager 并清理配置与数据目录。"
    else
        ok "已卸载服务与二进制文件（保留 /etc/proxymanager 与 $DATA_DIR）。"
    fi
    exit 0
fi

# Preserve existing /etc/proxymanager/env values during re-install unless explicitly passed
if [[ -f "$ENV_FILE" ]]; then
    while IFS='=' read -r k v; do
        [[ -z "$k" || "$k" == \#* ]] && continue
        v="${v%\"}"
        v="${v#\"}"
        case "$k" in
            PROXYMANAGER_WEB_ADDR)
                [[ "$EXPLICIT_WEB_ADDR" -eq 0 && -n "$v" ]] && WEB_ADDR="$v"
                ;;
            PROXYMANAGER_WEB_TOKEN)
                [[ "$EXPLICIT_TOKEN" -eq 0 && -n "$v" ]] && WEB_TOKEN="$v"
                ;;
            PROXYMANAGER_DATA_DIR)
                [[ "$EXPLICIT_DATA_DIR" -eq 0 && -n "$v" ]] && DATA_DIR="$v"
                ;;
        esac
    done < "$ENV_FILE"
fi

RAW_ARCH="$(uname -m)"
case "$RAW_ARCH" in
    x86_64|amd64)
        ARCH="amd64"
        XRAY_ASSET="Xray-linux-64.zip"
        ;;
    aarch64|arm64)
        ARCH="arm64"
        XRAY_ASSET="Xray-linux-arm64-v8a.zip"
        ;;
    *)
        err "暂不支持的 CPU 架构: $RAW_ARCH（目前支持 amd64/x86_64 与 arm64/aarch64）"
        ;;
esac

for dep in curl tar gzip; do
    command -v "$dep" >/dev/null 2>&1 || err "缺少基础依赖 '$dep'，请先通过 apt/yum/dnf 安装。"
done

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

# Resolve target version, asset URL and SHA-256 from latest.json (immune to GitHub API 403 rate limits)
ASSET_URL=""
ASSET_SHA=""
RESOLVED_VER="$TARGET_VERSION"

MANIFEST_JSON="$WORK_DIR/latest.json"
MANIFEST_URL="https://raw.githubusercontent.com/${REPO}/main/latest.json"
if [[ -n "$TARGET_VERSION" ]]; then
    MANIFEST_URL="https://raw.githubusercontent.com/${REPO}/main/releases/v${TARGET_VERSION}.json"
fi

log "正在查询发布清单 (${MANIFEST_URL})..."
if curl -fsSL --retry 3 --connect-timeout 15 "$MANIFEST_URL" -o "$MANIFEST_JSON" 2>/dev/null; then
    if command -v python3 >/dev/null 2>&1; then
        PARSED="$(python3 - "$MANIFEST_JSON" "$ARCH" <<'PY'
import json, sys
data = json.load(open(sys.argv[1], "r", encoding="utf-8"))
arch = sys.argv[2]
ver = str(data.get("version") or "").lstrip("vV")
url = ""
sha = ""
linux_assets = (data.get("linux") or {}).get("assets") or []
for a in linux_assets + (data.get("assets") or []):
    name = (a.get("name") or "").lower()
    if "linux" in name and arch in name and name.endswith(".tar.gz"):
        url = a.get("url") or ""
        sha = (a.get("sha256") or "").lower()
        break
print(f"{ver}\t{url}\t{sha}")
PY
)"
        IFS=$'\t' read -r m_ver m_url m_sha <<< "$PARSED"
        [[ -z "$RESOLVED_VER" ]] && RESOLVED_VER="$m_ver"
        ASSET_URL="$m_url"
        ASSET_SHA="$m_sha"
    else
        # Pure POSIX fallback without python3
        if [[ -z "$RESOLVED_VER" ]]; then
            RESOLVED_VER="$(grep -oE '"version"[[:space:]]*:[[:space:]]*"[^"]+"' "$MANIFEST_JSON" | head -n 1 | sed -E 's/.*"([^"]+)"/\1/')"
        fi
    fi
fi

if [[ -z "$RESOLVED_VER" ]]; then
    log "清单未命中，尝试通过 GitHub Releases API 获取最新版本..."
    RESOLVED_VER="$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
        | grep -oE '"tag_name"[[:space:]]*:[[:space:]]*"v?[^"]+"' | head -n 1 \
        | sed -E 's/.*"v?([^"]+)"/\1/' || true)"
fi

[[ -n "$RESOLVED_VER" ]] || err "无法解析最新版本号，请检查网络或通过 --version <X.Y.Z> 手动指定。"

ASSET_NAME="proxymanager-${RESOLVED_VER}-linux-${ARCH}.tar.gz"
if [[ -z "$ASSET_URL" ]]; then
    ASSET_URL="https://github.com/${REPO}/releases/download/v${RESOLVED_VER}/${ASSET_NAME}"
fi

log "正在下载 ProxyManager v${RESOLVED_VER} (linux/${ARCH})..."
TAR_PATH="$WORK_DIR/$ASSET_NAME"
curl -fL --retry 3 --progress-bar "$ASSET_URL" -o "$TAR_PATH"

if [[ -z "$ASSET_SHA" ]]; then
    SHA_FILE="$WORK_DIR/checksums.sha256"
    if curl -fsSL "https://github.com/${REPO}/releases/download/v${RESOLVED_VER}/ProxyManager-${RESOLVED_VER}.sha256" -o "$SHA_FILE" 2>/dev/null; then
        ASSET_SHA="$(grep "$ASSET_NAME" "$SHA_FILE" | awk '{print $1}' | head -n 1 | tr '[:upper:]' '[:lower:]' || true)"
    fi
fi

if [[ -n "$ASSET_SHA" ]] && command -v sha256sum >/dev/null 2>&1; then
    ACTUAL_SHA="$(sha256sum "$TAR_PATH" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
    if [[ "$ACTUAL_SHA" != "$ASSET_SHA" ]]; then
        err "SHA-256 校验失败! expected=${ASSET_SHA} actual=${ACTUAL_SHA}"
    fi
    ok "SHA-256 校验通过 (${ACTUAL_SHA:0:12}...)"
fi

tar -C "$WORK_DIR" -xzf "$TAR_PATH"
NEW_BIN="$(find "$WORK_DIR" -maxdepth 3 -type f -name proxymanager | head -n 1)"
[[ -n "$NEW_BIN" && -f "$NEW_BIN" ]] || err "压缩包中未找到 proxymanager 可执行文件"
chmod 0755 "$NEW_BIN"
"$NEW_BIN" version >/dev/null || err "新下载的 proxymanager 无法在当前系统运行"

# Atomic install
cp "$NEW_BIN" "${BIN_PATH}.new"
chmod 0755 "${BIN_PATH}.new"
mv -f "${BIN_PATH}.new" "$BIN_PATH"
ok "已安装 $BIN_PATH ($("$BIN_PATH" version))"

# Install Linux xray & gost proxy cores into <DATA_DIR>/cores
mkdir -p "$DATA_DIR/cores"

extract_zip_member() {
    local zip_path="$1"
    local member="$2"
    local dest="$3"
    if command -v unzip >/dev/null 2>&1; then
        unzip -oq "$zip_path" "$member" -d "$WORK_DIR/zip_out"
        mv -f "$WORK_DIR/zip_out/$member" "$dest"
    elif command -v python3 >/dev/null 2>&1; then
        python3 - "$zip_path" "$member" "$dest" <<'PY'
import sys, zipfile
with zipfile.ZipFile(sys.argv[1]) as zf:
    with zf.open(sys.argv[2]) as src, open(sys.argv[3], "wb") as dst:
        dst.write(src.read())
PY
    else
        return 1
    fi
}

install_xray_core() {
    if [[ -x "$DATA_DIR/cores/xray" ]] || command -v xray >/dev/null 2>&1; then
        ok "已检测到 Xray 内核，跳过重复下载"
        return
    fi
    log "正在下载 Linux (${ARCH}) Xray 内核..."
    local xray_url="https://github.com/XTLS/Xray-core/releases/latest/download/${XRAY_ASSET}"
    local xray_zip="$WORK_DIR/xray.zip"
    if curl -fsSL --retry 2 --connect-timeout 20 "$xray_url" -o "$xray_zip"; then
        mkdir -p "$WORK_DIR/zip_out"
        if extract_zip_member "$xray_zip" "xray" "$DATA_DIR/cores/xray"; then
            chmod 0755 "$DATA_DIR/cores/xray"
            ok "Xray 内核安装完成 ($("$DATA_DIR/cores/xray" version 2>/dev/null | head -n 1 || echo ok))"
            return
        fi
    fi
    warn "自动下载 Xray 失败（可能受网络影响），可稍后在 Web UI「热升级与维护」中一键安装。"
}

install_gost_core() {
    if [[ -x "$DATA_DIR/cores/gost" ]] || command -v gost >/dev/null 2>&1; then
        ok "已检测到 GOST 内核，跳过重复下载"
        return
    fi
    log "正在下载 Linux (${ARCH}) GOST 内核..."
    local gost_url
    gost_url="$(curl -fsSL --connect-timeout 15 "https://api.github.com/repos/go-gost/gost/releases/latest" 2>/dev/null \
        | grep -oE "https://github\.com/go-gost/gost/releases/download/[^\"]+linux_${ARCH}\.tar\.gz" | head -n 1 || true)"
    if [[ -z "$gost_url" ]]; then
        # Fallback to known stable release URL if GitHub API is rate limited
        gost_url="https://github.com/go-gost/gost/releases/download/v3.2.6/gost_3.2.6_linux_${ARCH}.tar.gz"
    fi
    local gost_tar="$WORK_DIR/gost.tar.gz"
    if curl -fsSL --retry 2 --connect-timeout 20 "$gost_url" -o "$gost_tar"; then
        mkdir -p "$WORK_DIR/gost_out"
        tar -C "$WORK_DIR/gost_out" -xzf "$gost_tar"
        local gost_bin
        gost_bin="$(find "$WORK_DIR/gost_out" -type f -name gost | head -n 1)"
        if [[ -n "$gost_bin" && -f "$gost_bin" ]]; then
            mv -f "$gost_bin" "$DATA_DIR/cores/gost"
            chmod 0755 "$DATA_DIR/cores/gost"
            ok "GOST 内核安装完成 ($("$DATA_DIR/cores/gost" -V 2>/dev/null | head -n 1 || echo ok))"
            return
        fi
    fi
    warn "自动下载 GOST 失败（可能受网络影响），可稍后在 Web UI「热升级与维护」中一键安装。"
}

install_singbox_core() {
    if [[ -x "$DATA_DIR/cores/sing-box" ]] || command -v sing-box >/dev/null 2>&1; then
        ok "已检测到 sing-box 内核，跳过重复下载"
        return
    fi
    log "正在下载 Linux (${ARCH}) sing-box 内核..."
    local sb_url
    sb_url="$(curl -fsSL --connect-timeout 15 "https://api.github.com/repos/SagerNet/sing-box/releases/latest" 2>/dev/null \
        | grep -oE "https://github\.com/SagerNet/sing-box/releases/download/[^\"]+-linux-${ARCH}\.tar\.gz" | head -n 1 || true)"
    if [[ -z "$sb_url" ]]; then
        sb_url="https://github.com/SagerNet/sing-box/releases/download/v1.12.25/sing-box-1.12.25-linux-${ARCH}.tar.gz"
    fi
    local sb_tar="$WORK_DIR/sing-box.tar.gz"
    if curl -fsSL --retry 2 --connect-timeout 20 "$sb_url" -o "$sb_tar"; then
        mkdir -p "$WORK_DIR/singbox_out"
        tar -C "$WORK_DIR/singbox_out" -xzf "$sb_tar"
        local sb_bin
        sb_bin="$(find "$WORK_DIR/singbox_out" -type f -name sing-box | head -n 1)"
        if [[ -n "$sb_bin" && -f "$sb_bin" ]]; then
            mv -f "$sb_bin" "$DATA_DIR/cores/sing-box"
            chmod 0755 "$DATA_DIR/cores/sing-box"
            ok "sing-box 内核安装完成 ($("$DATA_DIR/cores/sing-box" version 2>/dev/null | head -n 1 || echo ok))"
            return
        fi
    fi
    warn "自动下载 sing-box 失败（可能受网络影响），可稍后在 Web UI「热升级与维护」中一键安装。"
}

if [[ "$INSTALL_CORES" -eq 1 ]]; then
    install_xray_core
    install_gost_core
    install_singbox_core
fi

# Configure & enable systemd service (survives reboot!)
if [[ "$INSTALL_SERVICE" -eq 1 ]]; then
    if command -v systemctl >/dev/null 2>&1 && [[ -d /run/systemd/system ]]; then
        log "正在配置 systemd 守护服务（开机自启 + 异常自动拉起）..."
        "$BIN_PATH" service install \
            --web-addr "$WEB_ADDR" \
            --data-dir "$DATA_DIR" \
            --token "$WEB_TOKEN"
        sleep 1
        if systemctl is-active --quiet proxymanager.service; then
            ok "proxymanager.service 已启动并处于 active (running) 状态"
        else
            warn "服务已注册但尚未就绪，请执行 'journalctl -u proxymanager -n 50' 查看日志。"
        fi
    else
        warn "当前环境未运行 systemd（如容器环境），跳过 systemd 注册。可直接执行："
        warn "  proxymanager serve --web-addr ${WEB_ADDR} --data-dir ${DATA_DIR}"
    fi
fi

# Detect friendly IP for user summary
SERVER_IP="$(hostname -I 2>/dev/null | awk '{print $1}' || true)"
[[ -z "$SERVER_IP" ]] && SERVER_IP="127.0.0.1"
WEB_PORT="${WEB_ADDR##*:}"

echo ""
echo "================================================================"
echo "  ProxyManager Linux v${RESOLVED_VER} 安装完成！"
echo "================================================================"
echo "  Web 控制台:   http://${SERVER_IP}:${WEB_PORT}/"
echo "  本机 API:     http://127.0.0.1:${WEB_PORT}/api/health"
echo "  PAC 地址:     http://${SERVER_IP}:8088/proxy.pac"
echo "  数据目录:     ${DATA_DIR}"
echo "  环境配置:     ${ENV_FILE}"
if [[ -n "$WEB_TOKEN" ]]; then
    echo "  访问令牌:     已启用（见 ${ENV_FILE}）"
else
    echo "  访问令牌:     未启用（如需公网暴露，建议在 ${ENV_FILE} 设置 PROXYMANAGER_WEB_TOKEN）"
fi
echo ""
echo "  常用命令:"
echo "    proxymanager status                  # 查看服务与节点总览"
echo "    proxymanager add 'vless://...'       # 添加代理节点"
echo "    proxymanager sub add 'https://...'   # 导入机场订阅"
echo "    proxymanager start all               # 启动全部节点"
echo "    eval \"\$(proxymanager export-env)\"    # 当前终端启用代理"
echo "    proxymanager update check            # 检查热升级"
echo "    proxymanager service status|logs     # 查看 systemd 服务与日志"
echo "================================================================"
