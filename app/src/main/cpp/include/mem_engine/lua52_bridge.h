#pragma once

#include <stddef.h>
#include <stdint.h>

#if defined(__GNUC__)
#define GGLWB_LUA52_EXPORT __attribute__((visibility("default")))
#else
#define GGLWB_LUA52_EXPORT
#endif

#ifdef __cplusplus
extern "C" {
#endif

typedef struct GGLwbLua52Callbacks {
    void* context;
    const char* (*hostCall)(void* context, const char* method, const char* argsJson);
    void (*print)(void* context, const char* line);
    int (*isCancelled)(void* context);
} GGLwbLua52Callbacks;

typedef struct GGLwbLua52RuntimeProps {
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
} GGLwbLua52RuntimeProps;

typedef struct GGLwbLua52Result {
    int ok;
    int cancelled;
    int exited;
    int32_t exitCode;
    char* error;
} GGLwbLua52Result;

GGLWB_LUA52_EXPORT int gglwbLua52IsSupportedChunk(const char* data, size_t size);

GGLWB_LUA52_EXPORT void gglwbLua52Run(
    const char* source,
    size_t sourceSize,
    const char* chunkName,
    const char* scriptPath,
    const GGLwbLua52RuntimeProps* props,
    const GGLwbLua52Callbacks* callbacks,
    GGLwbLua52Result* outResult
);

GGLWB_LUA52_EXPORT void gglwbLua52FreeResult(GGLwbLua52Result* result);

#ifdef __cplusplus
}
#endif
