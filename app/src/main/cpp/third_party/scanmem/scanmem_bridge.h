#pragma once

#include <stddef.h>
#include <stdint.h>
#include <sys/types.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint64_t start;
    uint64_t end;
    uint32_t flag;
    int readable;
    int writable;
    int executable;
    int shared;
    const char* path;
} gg_scanmem_region;

typedef void (*gg_scanmem_match_callback)(uint64_t address, const uint8_t* raw, uint32_t flag, void* user);

void gg_scanmem_cancel(void);
int gg_scanmem_exact(
    pid_t pid,
    const gg_scanmem_region* regions,
    size_t region_count,
    int data_type,
    int64_t int_target,
    double float_target,
    int aligned,
    gg_scanmem_match_callback callback,
    void* user,
    size_t* total_matches,
    size_t* total_bytes
);

#ifdef __cplusplus
}
#endif
