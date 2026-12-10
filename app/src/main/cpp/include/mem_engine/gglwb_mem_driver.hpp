#pragma once

#include <cstddef>
#include <cstdint>
#include <vector>

namespace gglwbmem {

constexpr uint32_t MAX_SCAN_RANGES = 4096U;
constexpr uint32_t MAX_SCAN_MATCHES = 1048576U;

struct ProbeResult {
    bool ok = false;
    uint16_t major = 0;
    uint16_t minor = 0;
    uint16_t patch = 0;
    uint64_t features = 0;
    uint8_t lockless = 0;
    uint32_t page_size = 0;
    int err = -1;
};

struct ScanRange {
    uint64_t start_va;
    uint64_t size;
};

struct ScanValMatch {
    uint64_t va;
    uint64_t value;
};

struct ScanResult {
    int err = -1;
    uint64_t total = 0;
    std::vector<ScanValMatch> matches;
};

ProbeResult probe() noexcept;
long readMemory(int pid, uint64_t address, void* out, uint32_t size) noexcept;
long writeMemory(int pid, uint64_t address, const void* data, uint32_t size) noexcept;

// op: 1=EXACT 2=RANGE 4=NEQ 5=NOT_RANGE；读取通过 /dev/gglwb_mem，扫描在 Root 进程内完成。
ScanResult scan(int32_t pid,
                uint8_t type,
                uint8_t op,
                uint8_t align,
                uint64_t value,
                int64_t min_v,
                int64_t max_v,
                const std::vector<ScanRange>& ranges,
                uint32_t max_matches);

} // namespace gglwbmem
