#pragma once

#include <stddef.h>
#include <stdint.h>

#if defined(__GNUC__)
#define GGLWB_LUA53_EXPORT __attribute__((visibility("default")))
#else
#define GGLWB_LUA53_EXPORT
#endif

#ifdef __cplusplus
extern "C" {
#endif

typedef struct GGLwbLua53Callbacks {
    void* context;
    const char* (*hostCall)(void* context, const char* method, const char* argsJson);
    void (*print)(void* context, const char* line);
    int (*isCancelled)(void* context);
} GGLwbLua53Callbacks;

typedef struct GGLwbLua53RuntimeProps {
    const char* androidSdkInt;
    const char* packageName;
    const char* version;
    int32_t versionInt;
    int32_t build;
    const char* filesDir;
    const char* cacheDir;
    const char* extFilesDir;
    const char* extCacheDir;
    const char* extStorage;
    const char* pluginDir;
} GGLwbLua53RuntimeProps;

typedef struct GGLwbLua53Result {
    int ok;
    int cancelled;
    int exited;
    int32_t exitCode;
    char* error;
} GGLwbLua53Result;

GGLWB_LUA53_EXPORT int gglwbLua53IsSupportedChunk(const char* data, size_t size);

GGLWB_LUA53_EXPORT void gglwbLua53Run(
    const char* source,
    size_t sourceSize,
    const char* chunkName,
    const char* scriptPath,
    const GGLwbLua53RuntimeProps* props,
    const GGLwbLua53Callbacks* callbacks,
    GGLwbLua53Result* outResult
);

GGLWB_LUA53_EXPORT void gglwbLua53FreeResult(GGLwbLua53Result* result);

#ifdef __cplusplus
}
#endif
