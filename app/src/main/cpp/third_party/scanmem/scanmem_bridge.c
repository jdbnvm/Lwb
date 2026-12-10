#include "scanmem_bridge.h"
#include "scanmem.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void gg_scanmem_cancel(void) {
    sm_set_stop_flag(true);
}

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
) {
    static const scan_data_type_t type_map[] = {
        INTEGER8, INTEGER16, INTEGER32, INTEGER64, FLOAT32, FLOAT64
    };
    static const size_t size_map[] = {1, 2, 4, 8, 4, 8};
    if (pid <= 0 || !regions || region_count == 0 || data_type < 0 || data_type > 5) return -4;

    if (sm_globals.matches) {
        free(sm_globals.matches);
        sm_globals.matches = NULL;
    }
    if (sm_globals.regions) l_destroy(sm_globals.regions);
    sm_globals.regions = l_init();
    if (!sm_globals.regions) return -5;

    sm_globals.target = pid;
    sm_globals.options.no_ptrace = 1;
    sm_globals.options.backend = 1;
    sm_globals.options.scan_data_type = type_map[data_type];
    sm_globals.options.alignment = aligned ? size_map[data_type] : 1;
    sm_globals.num_matches = 0;
    sm_globals.stop_flag = false;

    element_t* tail = NULL;
    size_t bytes = 0;
    for (size_t i = 0; i < region_count; ++i) {
        const gg_scanmem_region* source = &regions[i];
        size_t path_len = source->path ? strlen(source->path) : 0;
        region_t* region = calloc(1, sizeof(region_t) + path_len);
        if (!region) goto no_memory;
        region->start = (void*)(uintptr_t)source->start;
        region->size = (unsigned long)(source->end - source->start);
        region->flags.read = source->readable != 0;
        region->flags.write = source->writable != 0;
        region->flags.exec = source->executable != 0;
        region->flags.shared = source->shared != 0;
        region->flags.private = source->shared == 0;
        region->type = source->executable ? REGION_TYPE_CODE : REGION_TYPE_MISC;
        region->id = (unsigned)i;
        if (path_len) memcpy(region->filename, source->path, path_len + 1);
        if (l_append(sm_globals.regions, tail, region) != 0) {
            free(region);
            goto no_memory;
        }
        tail = sm_globals.regions->tail;
        bytes += region->size;
    }
    if (total_bytes) *total_bytes = bytes;

    uservalue_t value;
    zero_uservalue(&value);
    char text[128];
    bool parsed;
    if (data_type >= 4) {
        snprintf(text, sizeof(text), "%.17g", float_target);
        parsed = parse_uservalue_float(text, &value);
    } else {
        snprintf(text, sizeof(text), "%lld", (long long)int_target);
        parsed = parse_uservalue_int(text, &value);
    }
    if (!parsed) {
        l_destroy(sm_globals.regions);
        sm_globals.regions = NULL;
        return -4;
    }

    bool ok = sm_searchregions(&sm_globals, MATCHEQUALTO, &value);
    free_uservalue(&value);
    bool cancelled = sm_globals.stop_flag;
    if (total_matches) *total_matches = sm_globals.num_matches;

    if (ok && !cancelled && sm_globals.matches && callback) {
        matches_and_old_values_swath* swath = sm_globals.matches->swaths;
        while (swath && swath->first_byte_in_child) {
            for (size_t index = 0; index < swath->number_of_bytes; ++index) {
                if (swath->data[index].match_info == flags_empty) continue;
                value_t old = data_to_val(swath, index);
                uint64_t address = (uint64_t)(uintptr_t)remote_address_of_nth_element(swath, index);
                uint32_t flag = 0;
                for (size_t i = 0; i < region_count; ++i) {
                    if (address >= regions[i].start && address < regions[i].end) {
                        flag = regions[i].flag;
                        break;
                    }
                }
                callback(address, old.bytes, flag, user);
            }
            swath = (matches_and_old_values_swath*)local_address_beyond_last_element(swath);
        }
    }

    if (sm_globals.matches) {
        free(sm_globals.matches);
        sm_globals.matches = NULL;
    }
    if (sm_globals.regions) {
        l_destroy(sm_globals.regions);
        sm_globals.regions = NULL;
    }
    if (cancelled) return -6;
    return ok ? 0 : -1;

no_memory:
    if (sm_globals.regions) {
        l_destroy(sm_globals.regions);
        sm_globals.regions = NULL;
    }
    return -5;
}
