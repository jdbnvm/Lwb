#!/usr/bin/env bash
# ============================================================================
# GGLwbMem 内核驱动通用构建脚本（源码适配 Linux 内核 4.4 ~ 7.x）
# ============================================================================
#
# 使用前准备：
#   1. 获取目标机型的完整内核源码（包含 Kbuild/Makefile、Module.symvers、.config）
#      - 方法 A：从目标手机提取 /proc/config.gz，解压为 .config 后放入内核源码根目录
#      - 方法 B：如果是 AOSP 项目，直接用 vendor 提供的内核源码
#
#   2. 确保内核源码已执行过 modules_prepare（生成头文件和符号）：
#      cd <KDIR>
#      make ARCH=arm64 CROSS_COMPILE=aarch64-linux-android- modules_prepare
#
#   3. 设置必要环境变量后运行本脚本：
#      KDIR=/path/to/android_kernel  \
#      ARCH=arm64                    \
#      LLVM=1                        \
#      ./build.sh
#
#   4. 编译产物：
#      gglwb_mem.ko                        最终可加载的内核模块
#      gglwb_mem.mod.c                     模块版本描述（vermagic 从这里读）
#      dist/gglwb_mem_<ver>_<arch>.ko      按内核版本命名的归档副本
#
# 兼容说明（源码级）：
#   - Linux 4.4   : 旧版 access_process_vm(task, ..., int write) 签名
#   - Linux 4.9~  : access_process_vm(task, ..., unsigned int gup_flags)
#   - Linux 5.0~  : access_process_vm(mm, ..., unsigned int gup_flags)
#   - Linux <4.12 : kmalloc/vmalloc 回退实现 kvmalloc/kvfree
#   - Linux 6.12+ : miscdevice 不再包含 mode 字段
#   内核模块必须使用目标机型内核源码编译，不能跨 vermagic 通用。
#
# 环境变量说明：
#   KDIR         目标内核源码根目录（必填）
#   ARCH         架构，默认 arm64（手机），可选 arm/x86/x86_64
#   CROSS_COMPILE  GCC 交叉编译前缀，默认自动检测
#   LLVM         设为 1 时使用 Clang（Android 内核推荐），默认 1
#   CLANG        Clang 可执行文件路径，默认 clang（NDK 或系统）
#   LLD          LLD 路径，默认 lld
# ============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# ---------- 环境变量 ----------
: "${KDIR:?请设置 KDIR=<目标内核源码根目录>}"
ARCH="${ARCH:-arm64}"
LLVM="${LLVM:-1}"
CLANG="${CLANG:-clang}"
LLD="${LLD:-lld}"

if [[ "$ARCH" != "arm64" && "$ARCH" != "arm" && "$ARCH" != "x86" && "$ARCH" != "x86_64" ]]; then
    echo "[错误] 不支持的架构: $ARCH（支持 arm64/arm/x86/x86_64）"
    exit 1
fi

# ---------- 内核版本检测 ----------
if [[ ! -f "$KDIR/Makefile" ]]; then
    echo "[错误] 找不到内核 Makefile：$KDIR/Makefile"
    exit 1
fi

# 提取内核版本号（X.Y.Z）
KERNEL_MAJOR=$(grep -E '^VERSION\s*=' "$KDIR/Makefile" | head -1 | sed 's/.*=\s*//')
KERNEL_PATCHLEVEL=$(grep -E '^PATCHLEVEL\s*=' "$KDIR/Makefile" | head -1 | sed 's/.*=\s*//')
KERNEL_VERSION="${KERNEL_MAJOR}.${KERNEL_PATCHLEVEL}"
if [[ -f "$KDIR/Makefile" ]]; then
    KERNEL_SUBLEVEL=$(grep -E '^SUBLEVEL\s*=' "$KDIR/Makefile" | head -1 | sed 's/.*=\s*//')
    KERNEL_VERSION="${KERNEL_VERSION}.${KERNEL_SUBLEVEL}"
fi
if [[ -z "$KERNEL_MAJOR" || -z "$KERNEL_PATCHLEVEL" || "$KERNEL_MAJOR" -lt 4 || "$KERNEL_MAJOR" -gt 7 ]]; then
    echo "[错误] 不支持的内核版本: $KERNEL_VERSION（源码适配范围 Linux 4.4 ~ 7.x）"
    exit 1
fi
if [[ "$KERNEL_MAJOR" -eq 4 && "$KERNEL_PATCHLEVEL" -lt 4 ]]; then
    echo "[警告] 内核 $KERNEL_VERSION 低于 4.4，未经过兼容性验证，仍会尝试构建"
fi

echo "========================================"
echo " GGLwbMem 驱动构建"
echo "========================================"
echo " 内核版本:   $KERNEL_VERSION"
echo " 架构:       $ARCH"
echo " KDIR:       $KDIR"
echo " LLVM/Clang: $CLANG (LLVM=$LLVM)"
echo "========================================"

# ---------- 内核配置检查 ----------
if [[ ! -f "$KDIR/.config" ]]; then
    echo ""
    echo "[警告] 内核源码根目录缺少 .config！"
    echo "  请执行：cd \"$KDIR\" && zcat /proc/config.gz > .config"
    echo "  然后：  make ARCH=$ARCH modules_prepare"
    echo ""
    read -rp "是否继续尝试构建？(y/N): " CONTINUE_WITHOUT_CONFIG
    [[ "$CONTINUE_WITHOUT_CONFIG" != "y" && "$CONTINUE_WITHOUT_CONFIG" != "Y" ]] && exit 1
else
    CONFIG_CHECKS=(
        "CONFIG_MODULES=y"
        "CONFIG_MODULE_UNLOAD=y"
    )
    if [[ "$KERNEL_MAJOR" -ge 5 ]]; then
        CONFIG_CHECKS+=("CONFIG_MODVERSIONS=y")
    fi
    for cfg in "${CONFIG_CHECKS[@]}"; do
        if ! grep -q "${cfg}=y" "$KDIR/.config" 2>/dev/null; then
            echo "[警告] .config 中缺少 $cfg"
        fi
    done
fi

# ---------- Module.symvers 检查 ----------
if [[ ! -f "$KDIR/Module.symvers" ]]; then
    echo ""
    echo "[警告] 找不到 Module.symvers！"
    echo "  请执行：cd \"$KDIR\" && make ARCH=$ARCH modules_prepare"
    echo ""
    if [[ -f "$KDIR/build/Module.symvers" ]]; then
        echo "[信息] 发现 $KDIR/build/Module.symvers，自动软链..."
        ln -sf build/Module.symvers "$KDIR/Module.symvers"
    else
        read -rp "是否继续尝试构建？(y/N): " CONTINUE_WITHOUT_SYMVERS
        [[ "$CONTINUE_WITHOUT_SYMVERS" != "y" && "$CONTINUE_WITHOUT_SYMVERS" != "Y" ]] && exit 1
    fi
fi

# ---------- 交叉编译器设置 ----------
if [[ "$LLVM" == "1" ]]; then
    # Clang 路径检测
    if ! command -v "$CLANG" &>/dev/null; then
        # 尝试找 NDK 里的 clang
        if [[ -n "${ANDROID_HOME:-}" || -n "${ANDROID_SDK_ROOT:-}" ]]; then
            NDK_ROOT="${ANDROID_NDK_HOME:-${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}/ndk}"
            if [[ -d "$NDK_ROOT" ]]; then
                LATEST_NDK=$(ls -t "$NDK_ROOT" 2>/dev/null | head -1)
                if [[ -n "$LATEST_NDK" ]]; then
                    NDK_HOST="linux-x86_64"
                    case "$(uname -s 2>/dev/null)" in
                        Darwin*) NDK_HOST="darwin-x86_64" ;;
                        MINGW*|MSYS*|CYGWIN*) NDK_HOST="windows-x86_64" ;;
                    esac
                    if [[ ! -x "$NDK_ROOT/$LATEST_NDK/toolchains/llvm/prebuilt/$NDK_HOST/bin/clang" && -x "$NDK_ROOT/$LATEST_NDK/toolchains/llvm/prebuilt/windows-x86_64/bin/clang" ]]; then
                        NDK_HOST="windows-x86_64"
                    fi
                    CLANG="$NDK_ROOT/$LATEST_NDK/toolchains/llvm/prebuilt/$NDK_HOST/bin/clang"
                    echo "[信息] 自动检测 NDK Clang: $CLANG"
                fi
            fi
        fi
    fi
    if ! command -v "$CLANG" &>/dev/null && [[ ! -x "$CLANG" ]]; then
        echo "[错误] 找不到 Clang，请安装 Android NDK 或设置 CLANG 变量"
        exit 1
    fi
    CROSS_COMPILE_FLAG=""
    case "$ARCH" in
        arm64) CROSS_COMPILE_FLAG="--target=aarch64-linux-gnu" ;;
        arm)   CROSS_COMPILE_FLAG="--target=arm-linux-gnueabi" ;;
        x86)   CROSS_COMPILE_FLAG="--target=i686-linux-gnu" ;;
        x86_64)CROSS_COMPILE_FLAG="--target=x86_64-linux-gnu" ;;
    esac
    export CC="$CLANG $CROSS_COMPILE_FLAG"
    export LD="$LLD"
    export AR="llvm-ar"
    export OBJCOPY="llvm-objcopy"
    export OBJDUMP="llvm-objdump"
    export STRIP="llvm-strip"
else
    # GCC
    CROSS_COMPILE="${CROSS_COMPILE:-aarch64-linux-android-}"
    export CROSS_COMPILE
fi

# ---------- 构建 ----------
echo ""
echo "[信息] 开始构建..."
echo ""

cd "$SCRIPT_DIR"

make clean 2>/dev/null || true

# 传递参数给内核 Kbuild
export KDIR
export ARCH
export LLVM
export CROSS_COMPILE

make modules -j"$(nproc 2>/dev/null || echo 4)"

echo ""
echo "========================================"
echo " 构建完成！"
echo "========================================"

if [[ -f "$SCRIPT_DIR/gglwb_mem.ko" ]]; then
    echo " 驱动文件: $SCRIPT_DIR/gglwb_mem.ko"
    ls -lh "$SCRIPT_DIR/gglwb_mem.ko"
    mkdir -p "$SCRIPT_DIR/dist"
    OUT_KO="$SCRIPT_DIR/dist/gglwb_mem_${KERNEL_VERSION}_${ARCH}.ko"
    cp -f "$SCRIPT_DIR/gglwb_mem.ko" "$OUT_KO"
    echo " 版本归档: $OUT_KO"
    echo ""
    echo " 设备 vermagic（请与目标手机内核核对）:"
    if [[ -f "$SCRIPT_DIR/gglwb_mem.mod.c" ]]; then
        VERMAGIC_LINE=$(grep -A1 'VERMAGIC' "$SCRIPT_DIR/gglwb_mem.mod.c" | tail -1 | sed 's/.*"\(.*\)".*/\1/')
        echo "  $VERMAGIC_LINE"
    fi
    echo ""
    echo " 加载命令（adb shell）:"
    echo "  su -c 'insmod /data/local/tmp/gglwb_mem.ko'"
    echo ""
    echo " 卸载命令:"
    echo "  su -c 'rmmod gglwb_mem'"
else
    echo "[错误] 没找到 gglwb_mem.ko，构建可能失败"
    exit 1
fi

echo "========================================"
