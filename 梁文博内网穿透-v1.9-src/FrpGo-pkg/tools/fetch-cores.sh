#!/usr/bin/env bash
# 重新下载内核并打上「相对路径」DNS 补丁
set -e
FRP_VER=0.72.0
DEST="$(cd "$(dirname "$0")/.." && pwd)/FrpGo/app/src/main/jniLibs/arm64-v8a"
mkdir -p "$DEST"

echo "1/3 下载 frp $FRP_VER ..."
curl -sSL -o /tmp/frp.tar.gz \
  "https://github.com/fatedier/frp/releases/download/v${FRP_VER}/frp_${FRP_VER}_linux_arm64.tar.gz"
tar xzf /tmp/frp.tar.gz -C /tmp
cp "/tmp/frp_${FRP_VER}_linux_arm64/frpc" "$DEST/libfrpc.so"

echo "2/3 下载 cloudflared ..."
curl -sSL -o "$DEST/libcloudflared.so" \
  "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64"

echo "3/3 打补丁 ..."
python3 - "$DEST" <<'PY'
import sys, os
pairs = [(b"/etc/resolv.conf", b"resolv.conf.zzz1"),
         (b"/etc/hosts", b"hosts.zzzz"),
         (b"/etc/nsswitch.conf", b"nsswitch.conf.zzz1")]
for name in ("libfrpc.so", "libcloudflared.so"):
    p = os.path.join(sys.argv[1], name)
    d = open(p, "rb").read()
    for a, b in pairs:
        assert len(a) == len(b), (a, b)
        d = d.replace(a, b)
    open(p, "wb").write(d)
    os.chmod(p, 0o644)
    print("  patched", name)
PY
echo "完成。"
