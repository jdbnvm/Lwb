#!/system/bin/sh
# ============================================================================
# GGLwbMem 驱动 —— 从 Android 手机提取内核源码准备脚本
# ============================================================================
#
# 这是一个 adb shell 脚本，用于在目标手机上提取：
#   1. /proc/config.gz  —— 内核配置
#   2. /proc/kallsyms    —— 带地址的符号表
#   3. /proc/version     —— vermagic
#   4. /boot/Image.gz    —— 内核镜像（如果存在）
#
# 使用方法（电脑端）：
#   adb shell sh /sdcard/extract-kernel-info.sh
#   adb pull /sdcard/gglwb-kernel-info ./
#
# 之后把这些文件交给开发者，或者配合 build.sh 本机构建 KO。
# ============================================================================

OUT=/sdcard/gglwb-kernel-info
mkdir -p "$OUT"

echo "===== GGLwbMem 内核信息收集 ====="
echo "输出目录: $OUT"
echo ""

# 1. /proc/version —— vermagic（最关键！）
echo "[1/5] /proc/version"
cat /proc/version > "$OUT/version.txt"
echo "  $(cat $OUT/version.txt)"

# 2. 内核配置（如果可用）
echo "[2/5] /proc/config.gz"
if [ -e /proc/config.gz ]; then
    cp /proc/config.gz "$OUT/config.gz"
    gunzip -c "$OUT/config.gz" > "$OUT/config" 2>/dev/null
    echo "  ✓ config.gz 已提取 ($(wc -c < $OUT/config.gz) 字节)"
else
    echo "  ✗ 无 /proc/config.gz（系统未启用 IKCONFIG）"
fi

# 3. 带地址的符号表
echo "[3/5] /proc/kallsyms"
cat /proc/kallsyms > "$OUT/kallsyms.txt"
SYM_COUNT=$(wc -l < "$OUT/kallsyms.txt")
echo "  ✓ kallsyms.txt 已提取 ($SYM_COUNT 行)"

# 4. 内核模块信息
echo "[4/5] /proc/modules"
cat /proc/modules > "$OUT/modules.txt"
echo "  ✓ modules.txt 已提取 ($(wc -l < $OUT/modules.txt) 行)"

# 5. boot 分区（可选）
echo "[5/5] 内核镜像"
for path in /boot/Image.gz /boot/Image /boot/kernel /boot/kernel.gz /sys/firmware/qcom,smem/boot/Image.gz; do
    if [ -e "$path" ]; then
        cp "$path" "$OUT/"
        echo "  ✓ 发现内核镜像: $path"
    fi
done

echo ""
echo "===== 收集完成 ====="
echo "请从电脑执行: adb pull $OUT ./gglwb-kernel-info"
echo "然后运行 gglwb-make.sh 或联系开发者构建对应 KO。"
echo ""
echo "设备信息:"
getprop ro.product.model 2>/dev/null
getprop ro.build.version.release 2>/dev/null
getprop ro.bootloader 2>/dev/null
uname -r
