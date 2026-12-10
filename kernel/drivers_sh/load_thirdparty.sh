#!/system/bin/sh
# ============================================================================
# 批量加载第三方内核驱动（TWT / NB9 / Paradise / SR / DIT）
# 把对应 .ko 放到 /data/local/tmp 后执行本脚本，会自动尝试常见文件名。
# 用法： su -c 'sh load_thirdparty.sh'
# ============================================================================

TMP=/data/local/tmp

try_insmod() {
    name="$1"
    shift
    for f in "$@"; do
        if [ -f "$f" ]; then
            insmod "$f" 2>/dev/null || /system/bin/insmod "$f" 2>/dev/null
            if [ $? -eq 0 ]; then
                echo "OK  $name <- $f"
                return 0
            fi
        fi
    done
    echo "SKIP $name （未找到可用 KO）"
    return 1
}

try_insmod twt     "$TMP/twt.ko" "$TMP/twt_driver.ko" "$TMP/TWT.ko"
try_insmod nb9     "$TMP/nb9.ko" "$TMP/NB9.ko"
try_insmod paradise "$TMP/paradise.ko" "$TMP/Paradise.ko"
try_insmod sr      "$TMP/sr.ko" "$TMP/sr_driver.ko"
try_insmod dit     "$TMP/dit.ko" "$TMP/DIT.ko"

echo ""
echo "----- 当前可见节点 -----"
for d in /dev/twt /dev/nb9 /dev/paradise /dev/sr /dev/dit /dev/gglwb_mem; do
    [ -c "$d" ] && echo "DEV OK $d"
done

echo ""
echo "----- 最近内核日志 -----"
dmesg | tail -n 10 2>/dev/null
