#!/system/bin/sh
# ============================================================================
# 多驱动自动探测（GGLwbMem / TWT / NB9 / Paradise / SR / DIT / RT）
# 用法： su -c 'sh auto_detect.sh'
# ============================================================================

echo "===== GGLwb 驱动探测 ====="
echo "kernel : $(uname -r)"
echo "device : $(getprop ro.product.model 2>/dev/null)"
echo ""

found=0
check_dev() {
    if [ -c "$1" ]; then
        echo "DEV  OK   $1"
        found=$((found + 1))
    fi
}
check_dev /dev/gglwb_mem
check_dev /dev/twt
check_dev /dev/twt_driver
check_dev /dev/nb9
check_dev /dev/paradise
check_dev /dev/sr
check_dev /dev/sr_driver
check_dev /dev/dit
check_dev /dev/rt
check_dev /dev/RT

if [ "$found" -eq 0 ]; then
    echo "DEV  NONE （没有发现任何已知驱动节点）"
fi

echo ""
echo "----- 已加载模块 -----"
if [ -r /proc/modules ]; then
    grep -Ei 'gglwb|twt|nb9|paradise|sr_driver|^sr |dit|rt_' /proc/modules 2>/dev/null || echo "(无匹配模块)"
else
    echo "(无法读取 /proc/modules)"
fi

echo ""
echo "----- 能力汇总 -----"
if [ -c /dev/gglwb_mem ]; then
    echo "CAP gglwb_mem : 读/写/精确扫描"
fi
if [ -c /dev/twt ] || [ -c /dev/nb9 ]; then
    echo "CAP twt/nb9   : 读/写/模块基址/硬件断点/触摸/陀螺仪"
fi
if [ -c /dev/paradise ]; then
    echo "CAP paradise  : 读/写/模块/断点"
fi
if [ -c /dev/sr ]; then
    echo "CAP sr        : 读/写/触摸/陀螺仪"
fi
if [ -c /dev/dit ]; then
    echo "CAP dit       : 读/写"
fi

echo ""
echo "提示：实际能否使用取决于该机型内核是否实现了对应 ioctl。"
