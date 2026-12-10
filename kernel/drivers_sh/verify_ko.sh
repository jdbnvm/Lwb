#!/system/bin/sh
# ============================================================================
# 校验 KO 是否与本机内核匹配（vermagic 对比）
# 用法： su -c 'sh verify_ko.sh /data/local/tmp/gglwb_mem.ko'
# ============================================================================

KO="${1:-/data/local/tmp/gglwb_mem.ko}"
if [ ! -f "$KO" ]; then
    echo "ERR 找不到 $KO"
    exit 1
fi

RUNNING="$(uname -r)"
echo "运行内核 : $RUNNING"

# 提取 KO 内的 vermagic 字符串
MOD="$(strings "$KO" 2>/dev/null | grep -m1 'SMP' | sed 's/ .*//')"
MODLINE="$(strings "$KO" 2>/dev/null | grep -m1 'SMP preempt\|SMP mod_unload\|SMP ')"
if [ -z "$MODLINE" ]; then
    echo "WARN 未在 KO 中读到 vermagic（可能被裁剪）"
    exit 3
fi
echo "KO vermagic: $MODLINE"

case "$MODLINE" in
    "$RUNNING"*)
        echo "OK vermagic 匹配，可尝试 insmod"
        exit 0
        ;;
    *)
        echo "ERR vermagic 不匹配：该 KO 不是本机内核构建的，禁止强刷（会内核崩溃）"
        exit 2
        ;;
esac
