cmake_minimum_required(VERSION 3.18)
project(MemDiagnosticEngine VERSION 2.1.0 LANGUAGES C CXX ASM)

set(CMAKE_C_STANDARD 17)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(UNIX)
    add_compile_definitions(_GNU_SOURCE)
endif()

option(MEMENGINE_BUILD_JNI "Build Android JNI shared library target" ON)

# Architecture & SIMD Detection (ARM64 NEON, ARMv7 NEON, x86 / x86_64)
if(CMAKE_SYSTEM_PROCESSOR MATCHES "aarch64|arm64|ARM64")
    message(STATUS "[MemEngine] Target Architecture: ARM64 (AArch64 NEON SIMD + ShadowHook enabled)")
    set(MEMENGINE_CXX_FLAGS -O3 -Wall -Wextra -fno-strict-aliasing
        -fvisibility=hidden -fvisibility-inlines-hidden
        -fstack-protector-strong -D_FORTIFY_SOURCE=2
        -ffunction-sections -fdata-sections)
    set(SH_ARCH "arm64")
    set(HAS_SHADOWHOOK ON)
    add_link_options(-Wl,-z,max-page-size=16384 -Wl,--gc-sections
        -Wl,-z,relro,-z,now -Wl,-z,noexecstack -Wl,-z,separate-code -Wl,--as-needed)
elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "arm|armv7|armeabi-v7a")
    message(STATUS "[MemEngine] Target Architecture: ARMv7 (NEON SIMD + ShadowHook enabled)")
    set(MEMENGINE_CXX_FLAGS -O3 -Wall -Wextra -mfpu=neon -mfloat-abi=softfp -fno-strict-aliasing
        -fvisibility=hidden -fvisibility-inlines-hidden
        -fstack-protector-strong -D_FORTIFY_SOURCE=2
        -ffunction-sections -fdata-sections)
    set(SH_ARCH "arm")
    set(HAS_SHADOWHOOK ON)
    add_link_options(-Wl,-z,max-page-size=16384 -Wl,--gc-sections
        -Wl,-z,relro,-z,now -Wl,-z,noexecstack -Wl,-z,separate-code -Wl,--as-needed)
else()
    message(STATUS "[MemEngine] Target Architecture: ${CMAKE_SYSTEM_PROCESSOR} (x86 / x86_64)")
    set(MEMENGINE_CXX_FLAGS -O3 -Wall -Wextra -fno-strict-aliasing -pthread
        -fvisibility=hidden -fvisibility-inlines-hidden
        -fstack-protector-strong -D_FORTIFY_SOURCE=2
        -ffunction-sections -fdata-sections)
    set(HAS_SHADOWHOOK OFF)
    add_link_options(-Wl,-z,max-page-size=16384 -Wl,--gc-sections
        -Wl,-z,relro,-z,now -Wl,-z,noexecstack -Wl,-z,separate-code -Wl,--as-needed)
endif()

find_package(Threads REQUIRED)

# ============================================================================
# 1. User-supplied xDL v2.4.0 (pure C17 static library)
# ============================================================================
set(XDL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/xdl")
file(GLOB XDL_SOURCES "${XDL_DIR}/*.c")
add_library(xdl STATIC ${XDL_SOURCES})
target_compile_features(xdl PRIVATE c_std_17)
target_compile_options(xdl PRIVATE -Os -ffunction-sections -fdata-sections -Wno-unused-parameter)
target_include_directories(xdl
    PUBLIC  "${XDL_DIR}/include"
    PRIVATE "${XDL_DIR}"
)

# ============================================================================
# 2. ByteDance ShadowHook (linked cleanly against our external xDL v2.4.0)
#    ShadowHook supports arm64-v8a and armeabi-v7a natively.
# ============================================================================
if(HAS_SHADOWHOOK)
    set(SH_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/shadowhook")
    file(GLOB SH_SOURCES
        "${SH_DIR}/*.c"
        "${SH_DIR}/arch/${SH_ARCH}/*.c"
        "${SH_DIR}/arch/${SH_ARCH}/*.S"
        "${SH_DIR}/common/*.c"
        "${SH_DIR}/third_party/bsd/*.c"
        "${SH_DIR}/third_party/lss/*.c"
    )
    add_library(shadowhook STATIC ${SH_SOURCES})
    target_compile_features(shadowhook PRIVATE c_std_11)
    target_compile_options(shadowhook PRIVATE -Os -ffunction-sections -fdata-sections -Wno-unused-parameter -Wno-sign-compare)
    target_include_directories(shadowhook
        PUBLIC  "${SH_DIR}/include"
        PRIVATE "${SH_DIR}"
                "${SH_DIR}/arch/${SH_ARCH}"
                "${SH_DIR}/common"
                "${SH_DIR}/third_party/bsd"
                "${SH_DIR}/third_party/lss"
    )
    target_link_libraries(shadowhook PUBLIC xdl)
    if(ANDROID)
        find_library(log-lib log)
        target_link_libraries(shadowhook PUBLIC ${log-lib})
    endif()
endif()

# ============================================================================
# 2.5 Embedded Lua 5.5.1 VM (Static C Library with Lua 5.3/5.5 Compat Shims)
# ============================================================================
set(LUA_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/lua")
file(GLOB LUA_SOURCES "${LUA_DIR}/*.c")
list(REMOVE_ITEM LUA_SOURCES
    "${LUA_DIR}/lua.c"
    "${LUA_DIR}/luac.c"
    "${LUA_DIR}/onelua.c"
)
add_library(lua_static STATIC ${LUA_SOURCES})
target_compile_features(lua_static PRIVATE c_std_17)
target_compile_definitions(lua_static PUBLIC
    LUA_COMPAT_GLOBAL=1
    LUA_COMPAT_5_3
    LUA_COMPAT_MATHLIB
    LUA_USE_POSIX
    LUA_USE_DLOPEN
)
target_compile_options(lua_static PRIVATE -O2 -ffunction-sections -fdata-sections -Wno-unused-parameter -Wno-sign-compare)
target_include_directories(lua_static PUBLIC "${LUA_DIR}")
target_link_libraries(lua_static PUBLIC m dl)

# Legacy GameGuardian 32-bit Lua 5.2 chunks run in an isolated VM. Hidden Lua
# symbols prevent collisions with the primary Lua 5.5 runtime.
set(LUA52_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/lua52")
file(GLOB LUA52_SOURCES "${LUA52_DIR}/*.c")
list(REMOVE_ITEM LUA52_SOURCES
    "${LUA52_DIR}/lua.c"
    "${LUA52_DIR}/luac.c"
    "${LUA52_DIR}/onelua.c"
)
add_library(gglwb_lua52 SHARED
    ${LUA52_SOURCES}
    src/lua52_bridge.cpp
)
target_compile_features(gglwb_lua52 PRIVATE c_std_17 cxx_std_20)
target_compile_definitions(gglwb_lua52 PRIVATE
    LUA_COMPAT_ALL=1
    LUA_USE_POSIX
    LUA_USE_DLOPEN
)
target_compile_options(gglwb_lua52 PRIVATE
    -O2 -ffunction-sections -fdata-sections
    -fvisibility=hidden -fvisibility-inlines-hidden
    -Wno-unused-parameter -Wno-sign-compare
)
target_link_options(gglwb_lua52 PRIVATE
    -Wl,--exclude-libs,ALL -Wl,--no-undefined -Wl,--gc-sections
    -Wl,-Bsymbolic-functions -Wl,-z,max-page-size=16384
)
target_include_directories(gglwb_lua52
    PUBLIC  "${CMAKE_CURRENT_SOURCE_DIR}/include"
    PRIVATE "${LUA52_DIR}"
)
target_link_libraries(gglwb_lua52 PRIVATE Threads::Threads dl m)

# GameGuardian Lua 5.3 chunks use the same isolated host bridge, but a real
# Lua 5.3 VM because bytecode is not portable between Lua minor versions.
set(LUA53_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/lua53")
file(GLOB LUA53_SOURCES "${LUA53_DIR}/*.c")
list(REMOVE_ITEM LUA53_SOURCES
    "${LUA53_DIR}/lua.c"
    "${LUA53_DIR}/luac.c"
    "${LUA53_DIR}/onelua.c"
)
add_library(gglwb_lua53 SHARED
    ${LUA53_SOURCES}
    src/lua52_bridge.cpp
)
target_compile_features(gglwb_lua53 PRIVATE c_std_17 cxx_std_20)
target_compile_definitions(gglwb_lua53 PRIVATE
    GGLWB_LUA53_BRIDGE=1
    LUA_COMPAT_ALL=1
    LUA_USE_POSIX
    LUA_USE_DLOPEN
)
target_compile_options(gglwb_lua53 PRIVATE
    -O2 -ffunction-sections -fdata-sections
    -fvisibility=hidden -fvisibility-inlines-hidden
    -Wno-unused-parameter -Wno-sign-compare
)
target_link_options(gglwb_lua53 PRIVATE
    -Wl,--exclude-libs,ALL -Wl,--no-undefined -Wl,--gc-sections
    -Wl,-Bsymbolic-functions -Wl,-z,max-page-size=16384
)
target_include_directories(gglwb_lua53
    PUBLIC  "${CMAKE_CURRENT_SOURCE_DIR}/include"
    PRIVATE "${LUA53_DIR}"
)
target_link_libraries(gglwb_lua53 PRIVATE Threads::Threads dl m)

# ============================================================================
# 3. Core Memory, Debugger, Dynamic Assembly & Embedded Lua 5.5.1 Engine
# ============================================================================
set(MEMENGINE_CORE_SOURCES
    src/maps_parser.cpp
    src/process_enum.cpp
    src/proc_io.cpp
    src/protected_vm.cpp
    src/mmap_store.cpp
    src/simd_kernel.cpp
    src/search_engine.cpp
    src/asm_engine.cpp
    src/debugger.cpp
    src/remote_alloc.cpp
    src/lua_engine.cpp
)

add_library(mem_engine_core STATIC ${MEMENGINE_CORE_SOURCES})
target_compile_options(mem_engine_core PRIVATE ${MEMENGINE_CXX_FLAGS})
target_include_directories(mem_engine_core PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<BUILD_INTERFACE:${LUA_DIR}>
)
target_link_libraries(mem_engine_core PUBLIC lua_static Threads::Threads dl m)

# ============================================================================
# 4. JNI Library, Root Daemon Executable & ShadowHook Speedhack Agent
# ============================================================================
if(MEMENGINE_BUILD_JNI)
    # Optional Root exact-search backends, linked only into the Root executable.
    set(SCANMEM_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/scanmem")
    add_library(scanmem_backend STATIC
        ${SCANMEM_DIR}/commands.c
        ${SCANMEM_DIR}/common.c
        ${SCANMEM_DIR}/handlers.c
        ${SCANMEM_DIR}/interrupt.c
        ${SCANMEM_DIR}/maps.c
        ${SCANMEM_DIR}/ptrace.c
        ${SCANMEM_DIR}/scanmem.c
        ${SCANMEM_DIR}/scanmem_bridge.c
        ${SCANMEM_DIR}/scanroutines.c
        ${SCANMEM_DIR}/sets.c
        ${SCANMEM_DIR}/show_message.c
        ${SCANMEM_DIR}/targetmem.c
        ${SCANMEM_DIR}/value.c
    )
    target_include_directories(scanmem_backend PUBLIC "${SCANMEM_DIR}")
    target_compile_definitions(scanmem_backend PRIVATE HAVE_PROCMEM=1 HAVE_GETLINE=1 PACKAGE_VERSION="0.17")
    target_compile_options(scanmem_backend PRIVATE -O2 -Wno-unused-parameter -Wno-sign-compare -Wno-pointer-arith)
    set_target_properties(scanmem_backend PROPERTIES POSITION_INDEPENDENT_CODE ON)

    set(KITTY_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/KittyMemoryEx/KittyMemoryEx")
    file(GLOB KITTY_SOURCES "${KITTY_DIR}/*.cpp")
    add_library(kitty_backend STATIC ${KITTY_SOURCES})
    target_include_directories(kitty_backend PUBLIC "${KITTY_DIR}")
    target_compile_definitions(kitty_backend PRIVATE kNO_KEYSTONE)
    target_compile_options(kitty_backend PRIVATE -O2 -Wno-unused-parameter)
    set_target_properties(kitty_backend PROPERTIES POSITION_INDEPENDENT_CODE ON)

    set(HAKUTAKU_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/Hakutaku/core")
    file(GLOB HAKUTAKU_SOURCES "${HAKUTAKU_DIR}/src/*.cpp")
    add_library(hakutaku_backend STATIC ${HAKUTAKU_SOURCES})
    target_include_directories(hakutaku_backend PUBLIC "${HAKUTAKU_DIR}/include")
    target_compile_options(hakutaku_backend PRIVATE -O2 -Wno-unused-parameter)
    if(CMAKE_SIZEOF_VOID_P EQUAL 8)
        target_compile_definitions(hakutaku_backend PUBLIC HAKUTAKU_64BIT)
    endif()
    set_target_properties(hakutaku_backend PROPERTIES POSITION_INDEPENDENT_CODE ON)

    # ShadowHook + xDL Agent library (libgglwb_agent.so)
    add_library(gglwb_agent SHARED
        src/gglwb_agent.cpp
    )
    target_compile_options(gglwb_agent PRIVATE ${MEMENGINE_CXX_FLAGS})
    # 第三方驱动对接头（RT Hook / 硬件断点 / TWT / DIT / Paradise / SR）
    target_include_directories(gglwb_agent PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/rt_hook"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/dit"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/paradise"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/sr"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_headers"
    )
    target_link_options(gglwb_agent PRIVATE -Wl,--exclude-libs,ALL -Wl,--no-undefined -Wl,--gc-sections -Wl,-z,relro,-z,now)
    target_link_libraries(gglwb_agent PRIVATE xdl Threads::Threads dl)
    if(HAS_SHADOWHOOK)
        target_link_libraries(gglwb_agent PRIVATE shadowhook)
    endif()

    # Main JNI library (libmem_engine_jni.so)
    # Linked cleanly against c++_static without DT_NEEDED on libgglwb_agent.so
    # to avoid leaking/importing libc++ symbols across shared libraries.
    add_library(mem_engine_jni SHARED
        jni/mem_engine_jni.cpp
    )
    target_compile_options(mem_engine_jni PRIVATE ${MEMENGINE_CXX_FLAGS})
    target_link_options(mem_engine_jni PRIVATE -Wl,--exclude-libs,ALL -Wl,--no-undefined -Wl,--gc-sections -Wl,-z,relro,-z,now)
    target_include_directories(mem_engine_jni PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    )
    target_include_directories(mem_engine_jni PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/rt_hook"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/dit"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/paradise"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_sdk/sr"
        "${CMAKE_CURRENT_SOURCE_DIR}/third_party/driver_headers"
    )
    target_link_libraries(mem_engine_jni PUBLIC mem_engine_core gglwb_lua52 gglwb_lua53 xdl Threads::Threads dl)

    # Root helper daemon executable (packaged as libmem_engine_root.so)
    add_executable(mem_engine_root
        src/root_helper_main.cpp
        src/root_backends.cpp
        src/gglwb_mem_driver.cpp
        src/hwbp_backend.cpp
    )
    target_compile_options(mem_engine_root PRIVATE ${MEMENGINE_CXX_FLAGS} -fPIE)
    target_include_directories(mem_engine_root PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/../../../../kernel/gglwb_mem>
    )
    target_link_options(mem_engine_root PRIVATE -pie)
    target_link_libraries(mem_engine_root PRIVATE
        mem_engine_core scanmem_backend kitty_backend hakutaku_backend Threads::Threads dl
    )
    set_target_properties(mem_engine_root PROPERTIES
        OUTPUT_NAME "mem_engine_root.so"
        PREFIX "lib"
    )
    if(DEFINED CMAKE_LIBRARY_OUTPUT_DIRECTORY)
        set_target_properties(mem_engine_root PROPERTIES
            RUNTIME_OUTPUT_DIRECTORY "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}"
        )
    endif()

    # UDP 抓包可执行文件（以 libudp_capture.so 名称打包到 jniLibs）
    add_executable(udp_capture src/udp_capture_main.cpp)
    target_compile_options(udp_capture PRIVATE ${MEMENGINE_CXX_FLAGS} -fPIE)
    target_link_options(udp_capture PRIVATE -pie)
    set_target_properties(udp_capture PROPERTIES OUTPUT_NAME "udp_capture.so" PREFIX "lib")
    if(DEFINED CMAKE_LIBRARY_OUTPUT_DIRECTORY)
        set_target_properties(udp_capture PROPERTIES
            RUNTIME_OUTPUT_DIRECTORY "${CMAKE_LIBRARY_OUTPUT_DIRECTORY}"
        )
    endif()

    if(ANDROID)
        find_library(log-lib log)
        target_link_libraries(gglwb_lua52 PRIVATE ${log-lib})
        target_link_libraries(gglwb_agent PRIVATE ${log-lib})
        target_link_libraries(mem_engine_jni PUBLIC ${log-lib})
        target_link_libraries(mem_engine_root PRIVATE ${log-lib})
    endif()
endif()

option(MEMENGINE_BUILD_TESTS "Build native protection differential tests" OFF)
if(MEMENGINE_BUILD_TESTS)
    add_executable(protected_vm_test
        tests/protected_vm_test.cpp
        src/protected_vm.cpp
    )
    target_include_directories(protected_vm_test PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/include")
    target_compile_features(protected_vm_test PRIVATE cxx_std_20)
    target_compile_options(protected_vm_test PRIVATE -O2)
endif()
