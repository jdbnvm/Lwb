@echo off
REM ============================================================================
REM GGLwbMem 内核驱动通用构建脚本（Windows 版，适配 Android 5.1 ~ 13+）
REM ============================================================================
REM
REM 使用方法（命令行设置环境变量后运行）：
REM   set KDIR=D:\android_kernel
REM   set ARCH=arm64
REM   build.bat
REM
REM 或者一行命令：
REM   cmd /c "set KDIR=D:\kernel& set ARCH=arm64& build.bat"
REM
REM 可选环境变量：
REM   KDIR          目标内核源码根目录（必填）
REM   ARCH          架构：arm64 / arm / x86_64，默认 arm64
REM   CROSS_COMPILE GCC 交叉编译前缀，默认 aarch64-linux-android-
REM   NDK_HOME      Android NDK 路径（自动检测）
REM
REM 构建产物：
REM   gglwb_mem.ko        最终内核模块
REM   gglwb_mem.mod.c     vermagic 等模块信息
REM ============================================================================

setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

if "%KDIR%"=="" (
    echo [错误] 请先设置 KDIR=^<目标内核源码根目录^>
    echo.
    echo 示例:
    echo   set KDIR=D:\android_kernel
    echo   set ARCH=arm64
    echo   build.bat
    exit /b 1
)

if not exist "%KDIR%\Makefile" (
    echo [错误] 找不到内核 Makefile: %KDIR%\Makefile
    exit /b 1
)

if "%ARCH%"=="" set "ARCH=arm64"

REM ---------- 内核版本检测 ----------
for /f "tokens=* delims==" %%i in ('findstr /r "^VERSION\s*=" "%KDIR%\Makefile"') do (
    set "KERNEL_MAJOR=%%i"
    set "KERNEL_MAJOR=!KERNEL_MAJOR:VERSION=!"
    set "KERNEL_MAJOR=!KERNEL_MAJOR: =!"
)
for /f "tokens=* delims==" %%i in ('findstr /r "^PATCHLEVEL\s*=" "%KDIR%\Makefile"') do (
    set "KERNEL_PATCH=%%i"
    set "KERNEL_PATCH=!KERNEL_PATCH:PATCHLEVEL=!"
    set "KERNEL_PATCH=!KERNEL_PATCH: =!"
)

echo ========================================
echo  GGLwbMem 驱动构建
echo ========================================
echo  内核版本:   !KERNEL_MAJOR!.!KERNEL_PATCH!
echo  架构:       %ARCH%
echo  KDIR:       %KDIR%
echo ========================================

REM ---------- .config 检查 ----------
if not exist "%KDIR%\.config" (
    echo.
    echo [警告] 内核源码缺少 .config
    echo  请将手机 /proc/config.gz 解压到 %KDIR%\.config
    echo  然后执行 make modules_prepare
    echo.
)

REM ---------- Module.symvers 检查 ----------
if not exist "%KDIR%\Module.symvers" (
    if exist "%KDIR%\build\Module.symvers" (
        echo [信息] 发现 build\Module.symvers，自动复制
        copy /y "%KDIR%\build\Module.symvers" "%KDIR%\Module.symvers" >nul
    ) else (
        echo [警告] 找不到 Module.symvers
        echo  请在 %KDIR% 中执行: make ARCH=%ARCH% modules_prepare
        echo.
    )
)

REM ---------- 查找 Clang ----------
set "CLANG="
where clang >nul 2>&1
if %errorlevel%==0 set "CLANG=clang"

if "%CLANG%"=="" (
    REM 尝试自动查找 NDK
    if not "%ANDROID_NDK_HOME%"=="" (
        for /f "tokens=*" %%i in ('dir /b /s "%ANDROID_NDK_HOME%\toolchains\llvm\prebuilt\*\bin\clang.exe" 2^>nul') do (
            set "CLANG=%%i"
            goto :found_clang
        )
    )
    if not "%ANDROID_HOME%"=="" (
        for /d %%d in ("%ANDROID_HOME%\ndk\*") do (
            for /f "tokens=*" %%i in ('dir /b /s "%%~d\toolchains\llvm\prebuilt\*\bin\clang.exe" 2^>nul') do (
                set "CLANG=%%i"
                goto :found_clang
            )
        )
    )
)
:found_clang

if "%CLANG%"=="" (
    echo [警告] 找不到 Clang，尝试用系统 GCC
    set "USE_GCC=1"
) else (
    echo [信息] 使用 Clang: %CLANG%
    set "USE_GCC=0"
)

REM ---------- 开始构建 ----------
echo.
echo [信息] 开始构建...
echo.

make clean 2>nul

set "CROSS_COMPILE=%CROSS_COMPILE%"
if "%CROSS_COMPILE%"=="" set "CROSS_COMPILE=aarch64-linux-android-"

if "%USE_GCC%"=="1" (
    make modules KDIR="%KDIR%" ARCH=%ARCH% CROSS_COMPILE=%CROSS_COMPILE% -j%NUMBER_OF_PROCESSORS%
) else (
    make modules KDIR="%KDIR%" ARCH=%ARCH% CC="%CLANG%" CROSS_COMPILE=%CROSS_COMPILE% -j%NUMBER_OF_PROCESSORS%
)

if errorlevel 1 (
    echo.
    echo [错误] 构建失败，请检查上面的报错
    exit /b 1
)

echo.
echo ========================================
echo  构建完成！
echo ========================================

if exist "%SCRIPT_DIR%gglwb_mem.ko" (
    echo.
    echo  驱动文件: %SCRIPT_DIR%gglwb_mem.ko
    for %%f in ("%SCRIPT_DIR%gglwb_mem.ko") do (
        echo  大小:     %%~zf 字节
    )
    echo.
    echo  设备 vermagic（请与目标手机核对）:
    if exist "%SCRIPT_DIR%gglwb_mem.mod.c" (
        findstr "VERMAGIC" "%SCRIPT_DIR%gglwb_mem.mod.c"
    )
    echo.
    echo  加载命令（adb shell）:
    echo   su -c "insmod /data/local/tmp/gglwb_mem.ko"
    echo.
    echo  卸载命令:
    echo   su -c "rmmod gglwb_mem"
    echo ========================================
) else (
    echo [错误] 没找到 gglwb_mem.ko，构建可能失败
    exit /b 1
)

endlocal
