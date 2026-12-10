#include "mem_engine/root_backends.hpp"
#include "mem_engine/mmap_store.hpp"

#include <KittyMemoryMgr.hpp>
#include <process.h>

#include <scanmem_bridge.h>

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstring>
#include <functional>
#include <iomanip>
#include <sstream>
#include <string>
#include <type_traits>

namespace root_backends {
namespace {

constexpr size_t CHUNK_SIZE = 1024 * 1024;
constexpr size_t MAX_IMPORTED = mem_engine::MmapCandidateStore::MAX_STORED_CANDIDATES;
std::atomic<bool> g_cancel{false};

uint8_t regionTag(uint32_t flag) noexcept {
    uint8_t tag = 0;
    while (flag > 1) {
        flag >>= 1;
        ++tag;
    }
    return tag;
}

void appendCandidate(
    std::vector<mem_engine::CandidateEntry>& out,
    uintptr_t address,
    const void* raw,
    mem_engine::DataType type,
    uint32_t flag,
    size_t& total
) {
    ++total;
    if (out.size() >= MAX_IMPORTED) return;
    mem_engine::CandidateEntry entry{};
    entry.address = address;
    entry.type = static_cast<uint8_t>(type);
    entry.regionTag = regionTag(flag);
    std::memcpy(&entry.rawValue, raw, std::min(sizeof(entry.rawValue), mem_engine::dataTypeSize(type)));
    out.push_back(entry);
}

template<typename T>
bool numericEqual(const uint8_t* data, int64_t intTarget, double floatTarget, double epsilon) {
    T value{};
    std::memcpy(&value, data, sizeof(value));
    if constexpr (std::is_floating_point_v<T>) {
        return std::isfinite(value) && std::abs(static_cast<double>(value) - floatTarget) <= epsilon;
    } else {
        return static_cast<int64_t>(value) == intTarget;
    }
}

bool matches(const uint8_t* data, mem_engine::DataType type, int64_t intTarget, double floatTarget, double epsilon) {
    switch (type) {
        case mem_engine::DataType::INT8: return numericEqual<int8_t>(data, intTarget, floatTarget, epsilon);
        case mem_engine::DataType::INT16: return numericEqual<int16_t>(data, intTarget, floatTarget, epsilon);
        case mem_engine::DataType::INT32: return numericEqual<int32_t>(data, intTarget, floatTarget, epsilon);
        case mem_engine::DataType::INT64: return numericEqual<int64_t>(data, intTarget, floatTarget, epsilon);
        case mem_engine::DataType::FLOAT: return numericEqual<float>(data, intTarget, floatTarget, epsilon);
        case mem_engine::DataType::DOUBLE: return numericEqual<double>(data, intTarget, floatTarget, epsilon);
        default: return false;
    }
}

mem_engine::EngineErrc scanWithReader(
    const std::vector<mem_engine::VmaRegion>& regions,
    mem_engine::DataType type,
    int64_t intTarget,
    double floatTarget,
    double epsilon,
    bool aligned,
    mem_engine::CancellationToken* token,
    const mem_engine::ProgressCallback& progress,
    const std::function<size_t(uintptr_t, void*, size_t)>& read,
    std::vector<mem_engine::CandidateEntry>& out,
    size_t& totalMatched
) {
    const size_t valueSize = mem_engine::dataTypeSize(type);
    const size_t step = aligned ? valueSize : 1;
    size_t totalBytes = 0;
    for (const auto& region : regions) totalBytes += region.endAddress - region.startAddress;
    size_t doneBytes = 0;
    std::vector<uint8_t> buffer(CHUNK_SIZE + valueSize - 1);

    for (const auto& region : regions) {
        const uintptr_t regionSize = region.endAddress - region.startAddress;
        uintptr_t offset = 0;
        while (offset < regionSize) {
            if (g_cancel.load(std::memory_order_acquire) || (token && token->isCancelled())) {
                return mem_engine::EngineErrc::ERR_CANCELLED;
            }
            const size_t logical = static_cast<size_t>(std::min<uintptr_t>(CHUNK_SIZE, regionSize - offset));
            const size_t requested = static_cast<size_t>(std::min<uintptr_t>(logical + valueSize - 1, regionSize - offset));
            const uintptr_t address = region.startAddress + offset;
            const size_t got = read(address, buffer.data(), requested);
            if (got >= valueSize) {
                const size_t scanBytes = std::min(logical, got - valueSize + 1);
                for (size_t pos = 0; pos < scanBytes; pos += step) {
                    const uint8_t* raw = buffer.data() + pos;
                    if (matches(raw, type, intTarget, floatTarget, epsilon)) {
                        appendCandidate(out, address + pos, raw, type, region.regionFlag, totalMatched);
                    }
                }
            }
            offset += logical;
            doneBytes += logical;
            if (progress) progress(doneBytes, totalBytes);
        }
    }
    return mem_engine::EngineErrc::OK;
}

mem_engine::EngineErrc scanmemSearch(
    int pid,
    const std::vector<mem_engine::VmaRegion>& regions,
    mem_engine::DataType type,
    int64_t intTarget,
    double floatTarget,
    bool aligned,
    mem_engine::CancellationToken* token,
    const mem_engine::ProgressCallback& progress,
    std::vector<mem_engine::CandidateEntry>& out,
    size_t& totalMatched
) {
    std::vector<gg_scanmem_region> input;
    input.reserve(regions.size());
    for (const auto& region : regions) {
        input.push_back(gg_scanmem_region{
            region.startAddress, region.endAddress, region.regionFlag,
            region.readable ? 1 : 0, region.writable ? 1 : 0, region.executable ? 1 : 0,
            region.isShared ? 1 : 0, region.pathname.c_str()
        });
    }
    struct Context {
        mem_engine::DataType type;
        std::vector<mem_engine::CandidateEntry>* out;
        size_t imported = 0;
    } context{type, &out, 0};
    auto callback = [](uint64_t address, const uint8_t* raw, uint32_t flag, void* user) {
        auto* ctx = static_cast<Context*>(user);
        appendCandidate(*ctx->out, static_cast<uintptr_t>(address), raw, ctx->type, flag, ctx->imported);
    };
    size_t totalBytes = 0;
    size_t reportedMatches = 0;
    int rc = gg_scanmem_exact(
        pid, input.data(), input.size(), static_cast<int>(type), intTarget, floatTarget,
        aligned ? 1 : 0, callback, &context, &reportedMatches, &totalBytes
    );
    totalMatched = reportedMatches;
    if (g_cancel.load(std::memory_order_acquire) || (token && token->isCancelled())) rc = -6;
    if (rc == -6) return mem_engine::EngineErrc::ERR_CANCELLED;
    if (rc == -5) return mem_engine::EngineErrc::ERR_NOMEM;
    if (rc == -4) return mem_engine::EngineErrc::ERR_INVAL;
    if (rc != 0) return mem_engine::EngineErrc::ERR_PERM;
    if (progress) progress(totalBytes, totalBytes);
    return mem_engine::EngineErrc::OK;
}

} // namespace

const char* name(Backend backend) noexcept {
    switch (backend) {
        case Backend::SCANMEM: return "scanmem";
        case Backend::KITTY_MEMORY_EX: return "KittyMemoryEx";
        case Backend::HAKUTAKU: return "Hakutaku";
        default: return "内置";
    }
}

bool supportsExact(mem_engine::DataType type) noexcept {
    return static_cast<uint8_t>(type) <= static_cast<uint8_t>(mem_engine::DataType::DOUBLE);
}

void cancel() noexcept {
    g_cancel.store(true, std::memory_order_release);
    gg_scanmem_cancel();
}

mem_engine::EngineErrc searchExact(
    Backend backend,
    int pid,
    const std::vector<mem_engine::VmaRegion>& regions,
    mem_engine::DataType type,
    int64_t intTarget,
    double floatTarget,
    double epsilon,
    bool aligned,
    mem_engine::CancellationToken* token,
    mem_engine::ProgressCallback progress,
    std::vector<mem_engine::CandidateEntry>& out,
    size_t& totalMatched
) {
    out.clear();
    totalMatched = 0;
    g_cancel.store(false, std::memory_order_release);
    if (pid <= 0 || !supportsExact(type)) return mem_engine::EngineErrc::ERR_INVAL;
    if (backend == Backend::SCANMEM) {
        return scanmemSearch(pid, regions, type, intTarget, floatTarget, aligned, token, progress, out, totalMatched);
    }
    if (backend == Backend::KITTY_MEMORY_EX) {
        KittyMemoryMgr manager;
        if (!manager.initialize(pid, EK_MEM_OP_SYSCALL, false)) return mem_engine::EngineErrc::ERR_PERM;
        auto reader = [&](uintptr_t address, void* data, size_t size) {
            return manager.readMem(address, data, size, MemMode::Normal);
        };
        return scanWithReader(regions, type, intTarget, floatTarget, epsilon, aligned, token, progress, reader, out, totalMatched);
    }
    if (backend == Backend::HAKUTAKU) {
        try {
            hak::process process(pid);
            process.set_memory_mode(hak::SYSCALL);
            auto reader = [&](uintptr_t address, void* data, size_t size) -> size_t {
                try {
                    process.read(static_cast<pointer>(address), data, size);
                    return size;
                } catch (...) {
                    return 0;
                }
            };
            return scanWithReader(regions, type, intTarget, floatTarget, epsilon, aligned, token, progress, reader, out, totalMatched);
        } catch (...) {
            return mem_engine::EngineErrc::ERR_PERM;
        }
    }
    return mem_engine::EngineErrc::ERR_INVAL;
}

} // namespace root_backends
