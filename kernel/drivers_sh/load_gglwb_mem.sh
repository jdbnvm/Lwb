#!/system/bin/sh
# ============================================================================
# 加载 / 卸载 GGLwbMem 驱动
# 用法： su -c 'sh load_gglwb_mem.sh load  [ko路径]'
#        su -c 'sh load_gglwb_mem.sh unload'
# ============================================================================

KO="${2:-/data/local/tmp/gglwb_mem.ko}"
ACTION="${1:-load}"

case "$ACTION" in
    load)
        if [ -c /dev/gglwb_mem ]; then
            echo "OK 已加载 (/dev/gglwb_mem 存在)"
            exit 0
        fi
        if [ ! -f "$KO" ]; then
            echo "ERR 找不到 KO: $KO"
            exit 1
        fi
        insmod "$KO" 2>/dev/null || /system/bin/insmod "$KO" 2>/dev/null
        if [ -c /dev/gglwb_mem ]; then
            echo "OK 加载成功: $KO"
        else
            echo "ERR 加载失败，请检查 vermagic / 符号 CRC 是否与本机内核匹配"
            dmesg | tail -n 8 2>/dev/null
            exit 2
        fi
        ;;
    unload)
        rmmod gglwb_mem 2>/dev/null || /system/bin/rmmod gglwb_mem 2>/dev/null
        if [ -c /dev/gglwb_mem ]; then
            echo "ERR 卸载失败（可能被占用）"
            exit 2
        fi
        echo "OK 已卸载"
        ;;
    *)
        echo "用法: $0 load|unload [ko路径]"
        exit 1
        ;;
esac
